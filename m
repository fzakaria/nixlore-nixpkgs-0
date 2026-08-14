From: "willshuttleworth" <willshuttle21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulletty: v0.2.2 -> v0.3.0
Date: Fri, 14 Aug 2026 03:12:58 +0000
Message-ID: <552508.patch.2936198fcc14@nixpkgs.nixlore.dev>
In-Reply-To: <552508@nixpkgs.nixlore.dev>
References: <552508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552508/commits/2936198fcc14aab8ebfb17f411e6a3a86857dddc
X-GitHub-Login: willshuttleworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulletty/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix
index 97ccb2722f0c..612c8007c36e 100644
--- a/pkgs/by-name/bu/bulletty/package.nix
+++ b/pkgs/by-name/bu/bulletty/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   rustPlatform,
+  cacert,
   fetchFromGitHub,
   pkg-config,
   openssl,
@@ -10,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bulletty";
-  version = "0.2.2";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "CrociDB";
     repo = "bulletty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Keo7Xl8dU5ZnUxXilf93qVv0tjx5O2JfWU1obzrprxo=";
+    hash = "sha256-ZuNug06zL89D7EWh6UFLiT/Xs/bQOEKY/UiDdkU091M=";
   };
 
   patches = [
@@ -24,14 +25,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./remove-rustfmt-exec.patch
   ];
 
-  cargoHash = "sha256-bwQcmA0/wQmwEobhDkDCi5s3MgxxCi0I4m2yuQ2/XZo=";
+  cargoHash = "sha256-fOuUBp5ij0ZqcRhhEIl3pAinsheIHF9VW9Uw3RB4pCI=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
 
+  checkInputs = [ cacert ];
+
   env.OPENSSL_NO_VENDOR = true;
 
+  # Upstream test binds a localhost TCP listener
+  __darwinAllowLocalNetworking = true;
+  sandboxProfile = ''
+    (allow mach-lookup
+     (global-name "com.apple.FSEvents")
+     (global-name "com.apple.SystemConfiguration.configd"))
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   doInstallCheck = true;
