From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] sapling: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:51:07 +0000
Message-ID: <488549.patch.f97a28e4c137@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/f97a28e4c13757480a5353c813e338a863e2b9ea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sapling/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
index 47fc32138f26..26ee322b641d 100644
--- a/pkgs/by-name/sa/sapling/package.nix
+++ b/pkgs/by-name/sa/sapling/package.nix
@@ -159,16 +159,18 @@ python312Packages.buildPythonApplication {
     libiconv
   ];
 
-  HGNAME = "sl";
-  LIBCLANG_PATH = "${lib.getLib libclang}/lib";
-  SAPLING_OSS_BUILD = "true";
-  SAPLING_VERSION = version;
-  SAPLING_VERSION_HASH =
-    let
-      sha1Hash = builtins.hashString "sha1" version;
-      hexSubstring = builtins.substring 0 16 sha1Hash;
-    in
-    lib.trivial.fromHexString hexSubstring;
+  env = {
+    HGNAME = "sl";
+    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
+    SAPLING_OSS_BUILD = "true";
+    SAPLING_VERSION = version;
+    SAPLING_VERSION_HASH =
+      let
+        sha1Hash = builtins.hashString "sha1" version;
+        hexSubstring = builtins.substring 0 16 sha1Hash;
+      in
+      lib.trivial.fromHexString hexSubstring;
+  };
 
   nativeInstallCheckInputs = [
     versionCheckHook
