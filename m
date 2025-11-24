From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cargo-auditable: Refactor to be use a fixed-point builder
Date: Mon, 24 Nov 2025 18:48:34 +0000
Message-ID: <464651.patch.55c486275882@nixpkgs.nixlore.dev>
In-Reply-To: <464651@nixpkgs.nixlore.dev>
References: <464651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464651/commits/55c48627588220fff38aabdbd8f6f80a41ba2728
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/rust/cargo-auditable.nix        | 121 ++++++++++--------
 1 file changed, 65 insertions(+), 56 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
index 2abda28c4d11..e1cf713e819a 100644
--- a/pkgs/development/compilers/rust/cargo-auditable.nix
+++ b/pkgs/development/compilers/rust/cargo-auditable.nix
@@ -8,41 +8,6 @@
 }:
 
 let
-  args = rec {
-    pname = "cargo-auditable";
-    version = "0.6.5";
-
-    src = fetchFromGitHub {
-      owner = "rust-secure-code";
-      repo = "cargo-auditable";
-      rev = "v${version}";
-      sha256 = "sha256-zjv2/qZM0vRyz45DeKRtPHaamv2iLtjpSedVTEXeDr8=";
-    };
-
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit pname version src;
-      hash = "sha256-oTPGmoGlNfPVZ6qha/oXyPJp94fT2cNlVggbIGHf2bc=";
-    };
-
-    checkFlags = [
-      # requires wasm32-unknown-unknown target
-      "--skip=test_wasm"
-    ];
-
-    meta = {
-      description = "Tool to make production Rust binaries auditable";
-      mainProgram = "cargo-auditable";
-      homepage = "https://github.com/rust-secure-code/cargo-auditable";
-      changelog = "https://github.com/rust-secure-code/cargo-auditable/blob/v${version}/cargo-auditable/CHANGELOG.md";
-      license = with lib.licenses; [
-        mit # or
-        asl20
-      ];
-      maintainers = with lib.maintainers; [ RossSmyth ];
-      broken = stdenv.hostPlatform != stdenv.buildPlatform;
-    };
-  };
-
   rustPlatform = makeRustPlatform {
     inherit (buildPackages) rustc;
     cargo = buildPackages.cargo.override {
@@ -50,27 +15,71 @@ let
     };
   };
 
-  bootstrap = rustPlatform.buildRustPackage (
-    args
-    // {
-      auditable = false;
-    }
-  );
-in
+  auditableBuilder = lib.extendMkDerivation {
+    constructDrv = rustPlatform.buildRustPackage.override { cargo-auditable = bootstrap; };
 
-rustPlatform.buildRustPackage.override { cargo-auditable = bootstrap; } (
-  args
-  // {
-    nativeBuildInputs = [
-      installShellFiles
-    ];
+    extendDrvArgs =
+      finalAttrs:
+      {
+        pname ? "cargo-auditable",
+        auditable ? true,
+        ...
+      }:
+      {
+        inherit auditable pname;
+        version = "0.6.5";
 
-    postInstall = ''
-      installManPage cargo-auditable/cargo-auditable.1
-    '';
+        src = fetchFromGitHub {
+          owner = "rust-secure-code";
+          repo = "cargo-auditable";
+          tag = "v${finalAttrs.version}";
+          hash = "sha256-zjv2/qZM0vRyz45DeKRtPHaamv2iLtjpSedVTEXeDr8=";
+        };
 
-    passthru = {
-      inherit bootstrap;
-    };
-  }
-)
+        cargoHash = "sha256-oTPGmoGlNfPVZ6qha/oXyPJp94fT2cNlVggbIGHf2bc=";
+
+        nativeBuildInputs = [
+          installShellFiles
+        ];
+
+        checkFlags = [
+          # requires wasm32-unknown-unknown target
+          "--skip=test_wasm"
+        ]
+        ++ lib.optionals (!auditable) [
+          "--skip=test_proc_macro"
+          "--skip=test_self_hosting"
+        ];
+
+        postInstall = ''
+          installManPage cargo-auditable/cargo-auditable.1
+        '';
+
+        passthru = {
+          inherit bootstrap;
+        };
+
+        meta = {
+          description = "Tool to make production Rust binaries auditable";
+          mainProgram = "cargo-auditable";
+          homepage = "https://github.com/rust-secure-code/cargo-auditable";
+          changelog = "https://github.com/rust-secure-code/cargo-auditable/blob/v${finalAttrs.version}/cargo-auditable/CHANGELOG.md";
+          license = with lib.licenses; [
+            mit # or
+            asl20
+          ];
+          maintainers = with lib.maintainers; [ RossSmyth ];
+          broken = stdenv.hostPlatform != stdenv.buildPlatform;
+        };
+      };
+  };
+
+  # cargo-auditable cannot be built with cargo-auditable until cargo-auditable is built
+  bootstrap = auditableBuilder {
+    pname = "cargo-auditable-bootstrap";
+    auditable = false;
+  };
+in
+auditableBuilder {
+  auditable = true;
+}
