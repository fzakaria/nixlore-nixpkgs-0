From: "axunes" <axunes@axunes.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vcv-rack: vendor 404'd fix-segfault-on-linux.patch
Date: Sun, 05 Jul 2026 05:02:44 +0000
Message-ID: <538580.patch.598968eba5d4@nixpkgs.nixlore.dev>
In-Reply-To: <538580@nixpkgs.nixlore.dev>
References: <538580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538580/commits/598968eba5d4ece8053661b06e1e549811e25eb6
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Peder Bergebakken Sundt <pbsds@hotmail.com>

(cherry picked from commit 59d20a630d7448400f150342edcca8afd58c1257)
---
 .../by-name/vc/vcv-rack/fix-segfault-on-linux.patch | 13 +++++++++++++
 pkgs/by-name/vc/vcv-rack/package.nix                |  8 +++-----
 2 files changed, 16 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/vc/vcv-rack/fix-segfault-on-linux.patch

diff --git a/pkgs/by-name/vc/vcv-rack/fix-segfault-on-linux.patch b/pkgs/by-name/vc/vcv-rack/fix-segfault-on-linux.patch
new file mode 100644
index 000000000000..09dbe3b94ff4
--- /dev/null
+++ b/pkgs/by-name/vc/vcv-rack/fix-segfault-on-linux.patch
@@ -0,0 +1,13 @@
+--- a/src/window/Window.cpp
++++ b/src/window/Window.cpp
+@@ -819,6 +819,10 @@
+ 	glfwInitHint(GLFW_COCOA_MENUBAR, GLFW_FALSE);
+ #endif
+ 
++#if defined ARCH_LIN
++	glfwInitHint(GLFW_PLATFORM, GLFW_PLATFORM_X11);
++#endif
++
+ 	glfwSetErrorCallback(errorCallback);
+ 	err = glfwInit();
+ 	if (err != GLFW_TRUE) {
diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index 97f4e51cab15..3d0b35ea1b16 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -170,11 +170,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./rack-minimize-vendoring.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    (fetchpatch {
-      name = "fix-segfault-on-linux.patch";
-      url = "https://github.com/VCVRack/Rack/pull/1944.patch";
-      hash = "sha256-dlndyCfCznGDzlWNWrQTgh+FtmsrrL2DVuRE0xCxUck=";
-    })
+    # https://github.com/VCVRack/Rack/pull/1944
+    # https://github.com/VCVRack/Rack/commit/9f0eb9a0da8e9d6f1729f823555fdac2135214f0
+    ./fix-segfault-on-linux.patch
   ];
 
   prePatch = ''
