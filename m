From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vicinae: enable __structuredAttrs
Date: Sun, 04 Oct 2026 10:05:57 +0000
Message-ID: <570111.patch.194d66e43792@nixpkgs.nixlore.dev>
In-Reply-To: <570111@nixpkgs.nixlore.dev>
References: <570111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570111/commits/194d66e43792326152a6218ed89cbff209fb85fb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index c3ca403472f6..a4b4d0e03a0f 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
   version = "0.29.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
@@ -60,8 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     "CMAKE_INSTALL_LIBDIR" = "lib";
   };
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -111,12 +112,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   qtWrapperArgs = [
-    "--prefix PATH :  ${
-      lib.makeBinPath [
-        nodejs
-        (placeholder "out")
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      nodejs
+      (placeholder "out")
+    ])
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
