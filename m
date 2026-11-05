From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-language-tools: 0.11.0 -> 0.12.0
Date: Thu, 05 Nov 2026 23:34:07 +0000
Message-ID: <583819.patch.101a863a9980@nixpkgs.nixlore.dev>
In-Reply-To: <583819@nixpkgs.nixlore.dev>
References: <583819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583819/commits/101a863a9980ade51a9bb2bce35bf1c9cf9c9b4c
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gplane.wasm-language-tools/default.nix        |  4 ++--
 pkgs/by-name/wa/wasm-language-tools/package.nix   | 15 +++------------
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
index 44e21076b955..5cfd7c5514b0 100644
--- a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
@@ -14,8 +14,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "gplane";
     name = "wasm-language-tools";
-    version = "1.21.0";
-    hash = "sha256-r1gnq12O/tNx175/nmrQD3b7HVipVT0pEoLvg2HrWwI=";
+    version = "1.22.2";
+    hash = "sha256-5BpOq+YmC4hbhe7oGViFfy1vO2EjEp8HTjW3DoTPk6M=";
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/wa/wasm-language-tools/package.nix b/pkgs/by-name/wa/wasm-language-tools/package.nix
index 906691552167..473ad7497202 100644
--- a/pkgs/by-name/wa/wasm-language-tools/package.nix
+++ b/pkgs/by-name/wa/wasm-language-tools/package.nix
@@ -11,25 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasm-language-tools";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "g-plane";
     repo = "wasm-language-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XyVWNhVDo190/hnKj6A5dDYnlO9/WI0GYJIrkyfUkTw=";
+    hash = "sha256-emiSs0I5g47WIs/3HKd/R+RGwC3Ej6kIGEnUqkFWibk=";
   };
 
-  patches = [
-    # Fix test for Rust 1.98: https://github.com/rust-lang/rust/pull/155527
-    (fetchpatch {
-      name = "update-snapshot-for-rust-1.98.patch";
-      url = "https://github.com/g-plane/wasm-language-tools/commit/d7cabdba9fa90ec74a461dcc6b470288184d6c86.patch";
-      hash = "sha256-dPPMebvNVVtFTURsxGGHTwZ6SM3CDMlZucENzwOO6/4=";
-    })
-  ];
-
-  cargoHash = "sha256-VoApXHdD8SF8ZqnDVynxunjVoZ5WKai2Xzw0UYy7hSg=";
+  cargoHash = "sha256-SDeKzo/w0VNi9Nzm9DzrhsUsUo0rlGn/4y6aKCgVQmg=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/wat_server";
