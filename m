From: "BlackCorsair" <BlackCorsair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: fix missing libz.so.1 at runtime
Date: Tue, 08 Dec 2026 23:26:35 +0000
Message-ID: <599633.patch.a26cc3415431@nixpkgs.nixlore.dev>
In-Reply-To: <599633@nixpkgs.nixlore.dev>
References: <599633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599633/commits/a26cc341543136b57f1e4b38fe9f12e7d9c98305
X-GitHub-Login: BlackCorsair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/linux.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index 3a7eeac1d519..053b78708b19 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -17,7 +17,7 @@
   # buildInputs
   libayatana-appindicator,
 
-  # runtimeDependencies
+  # extraWrapProgramArgs
   zlib,
 
   # passthru
@@ -52,8 +52,6 @@ flutter341.buildFlutterApplication (finalAttrs: {
 
   buildInputs = [ libayatana-appindicator ];
 
-  runtimeDependencies = [ zlib ];
-
   customSourceBuilders.rust_lib_localsend_app =
     { version, src, ... }:
     stdenvNoCC.mkDerivation (finalAttrs': {
@@ -90,7 +88,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    "${placeholder "out"}/app/localsend/lib"
+    "${placeholder "out"}/app/localsend/lib:${lib.makeLibraryPath [ zlib ]}"
   ];
 
   desktopItems = [
