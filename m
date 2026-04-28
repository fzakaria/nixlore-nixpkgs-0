From: "Tomoaki Kawada" <kawada@kmckk.co.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glib: replace all conditional Meson feature options with `lib.mesonEnable`
Date: Tue, 28 Apr 2026 06:56:33 +0000
Message-ID: <514333.patch.e755ec498968@nixpkgs.nixlore.dev>
In-Reply-To: <514333@nixpkgs.nixlore.dev>
References: <514333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514333/commits/e755ec4989685fb22baecead1f20c25950102da7
X-GitHub-Login: kawadakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glib/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 0bb1b8f3adbe..4408d1ad4a39 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -77,6 +77,8 @@ let
     &&
       # dtrace support requires sys/sdt.h header
       lib.meta.availableOn stdenv.hostPlatform libsystemtap;
+
+  withSysprofCapture = !stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isFreeBSD;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -160,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     finalAttrs.setupHook
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isFreeBSD && !stdenv.hostPlatform.isWindows) [
+  ++ lib.optionals withSysprofCapture [
     libsysprof-capture
   ]
   ++ [
@@ -230,16 +232,12 @@ stdenv.mkDerivation (finalAttrs: {
     # FIXME: Fails when linking target glib/tests/libconstructor-helper.so
     # relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
     "-Dtests=${lib.boolToString (!stdenv.hostPlatform.isStatic)}"
-  ]
-  ++ lib.optionals (!lib.meta.availableOn stdenv.hostPlatform elfutils) [
-    "-Dlibelf=disabled"
+    (lib.mesonEnable "libelf" (lib.meta.availableOn stdenv.hostPlatform elfutils))
+    # sysprof-capture does not build on Windows
+    (lib.mesonEnable "sysprof" withSysprofCapture)
   ]
   ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
     "-Dxattr=false"
-    "-Dsysprof=disabled" # sysprof-capture does not build on FreeBSD
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isWindows [
-    "-Dsysprof=disabled" # sysprof-capture does not build on Windows
   ];
 
   env = {
