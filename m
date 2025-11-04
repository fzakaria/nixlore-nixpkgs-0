From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-shear: 1.5.1 -> 1.6.2
Date: Tue, 04 Nov 2025 14:28:51 +0000
Message-ID: <458486.patch.5bfcc0b01f54@nixpkgs.nixlore.dev>
In-Reply-To: <458486@nixpkgs.nixlore.dev>
References: <458486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458486/commits/5bfcc0b01f5477a24697b57015d0551e50aa1d50
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-shear/package.nix | 50 +++++++++++++++----------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-shear/package.nix b/pkgs/by-name/ca/cargo-shear/package.nix
index e87f68db14ac..d7fa1f01c8fc 100644
--- a/pkgs/by-name/ca/cargo-shear/package.nix
+++ b/pkgs/by-name/ca/cargo-shear/package.nix
@@ -1,38 +1,48 @@
 {
-  fetchFromGitHub,
   lib,
+  fetchCrate,
   rustPlatform,
+  nix-update-script,
   testers,
-  cargo-shear,
 }:
-let
-  version = "1.5.1";
-in
-rustPlatform.buildRustPackage {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-shear";
-  inherit version;
+  version = "1.6.2";
+
+  src = fetchCrate {
+    pname = "cargo-shear";
+    version = finalAttrs.version;
+    hash = "sha256-5N8sAKStdQnrgzXECxu/oRuGVLwLx/KfW2vcPClVZGM=";
+  };
+
+  cargoHash = "sha256-WdB4oJtQAh90Fe+Km+SddpmyvHdyemo3KsuRyBtZ5FY=";
 
-  src = fetchFromGitHub {
-    owner = "Boshen";
-    repo = "cargo-shear";
-    rev = "v${version}";
-    hash = "sha256-4qj+hSoByE5sfT9LTm7hsYsYpOJc5Yxak1V980L/F3c=";
+  env = {
+    # https://github.com/Boshen/cargo-shear/blob/v1.6.2/src/lib.rs#L51-L54
+    SHEAR_VERSION = finalAttrs.version;
   };
 
-  cargoHash = "sha256-btXeytQRZ74S55cbANRGHmLPSXssNPpE/yjA1cJTy7g=";
+  # Integration tests require network access
+  cargoTestFlags = [
+    "--lib"
+  ];
 
-  # https://github.com/Boshen/cargo-shear/blob/a0535415a3ea94c86642f39f343f91af5cdc3829/src/lib.rs#L20-L23
-  SHEAR_VERSION = version;
-  passthru.tests.version = testers.testVersion {
-    package = cargo-shear;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
   };
 
   meta = {
     description = "Detect and remove unused dependencies from Cargo.toml";
     mainProgram = "cargo-shear";
     homepage = "https://github.com/Boshen/cargo-shear";
-    changelog = "https://github.com/Boshen/cargo-shear/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/Boshen/cargo-shear/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = [ lib.licenses.mit ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.cathalmullan ];
   };
-}
+})
