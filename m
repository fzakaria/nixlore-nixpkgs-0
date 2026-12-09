From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulkan-volk: hardcode libvulkan path
Date: Wed, 09 Dec 2026 15:08:02 +0000
Message-ID: <599872.patch.23ef5e4cd19a@nixpkgs.nixlore.dev>
In-Reply-To: <599872@nixpkgs.nixlore.dev>
References: <599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599872/commits/23ef5e4cd19a57d3854d771fe0b16cb5fb4cae7d
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

volkInitialize() dlopen()s libvulkan.so.1 by bare name. This fails
unless libvulkan is already loaded or on the library search path. Use
the vulkan-loader store path instead.
---
 pkgs/by-name/vu/vulkan-volk/package.nix | 23 +++++++++++++++++++++++
 pkgs/by-name/vu/vulkan-volk/test.c      |  6 ++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/vu/vulkan-volk/test.c

diff --git a/pkgs/by-name/vu/vulkan-volk/package.nix b/pkgs/by-name/vu/vulkan-volk/package.nix
index 45757845ccf7..d04f031cf835 100644
--- a/pkgs/by-name/vu/vulkan-volk/package.nix
+++ b/pkgs/by-name/vu/vulkan-volk/package.nix
@@ -2,8 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  runCommandCC,
   cmake,
   vulkan-headers,
+  vulkan-loader,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,11 +19,32 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bewo8ZLkNrM9ja5QdXzfdcPaakKtDH0uV8TtGSTv/Q8=";
   };
 
+  postPatch = ''
+    substituteInPlace volk.c \
+      --replace-fail 'dlopen("libvulkan.' 'dlopen("${lib.getLib vulkan-loader}/lib/libvulkan.'
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ vulkan-headers ];
 
   cmakeFlags = [ "-DVOLK_INSTALL=1" ];
 
+  passthru.tests = {
+    initialize =
+      runCommandCC "vulkan-volk-initialize-test"
+        {
+          buildInputs = [
+            finalAttrs.finalPackage
+            vulkan-headers
+          ];
+        }
+        ''
+          $CC ${./test.c} -lvolk -o test
+          ./test
+          touch $out
+        '';
+  };
+
   meta = {
     description = "Meta loader for Vulkan API";
     homepage = "https://github.com/zeux/volk";
diff --git a/pkgs/by-name/vu/vulkan-volk/test.c b/pkgs/by-name/vu/vulkan-volk/test.c
new file mode 100644
index 000000000000..3439c33103e3
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-volk/test.c
@@ -0,0 +1,6 @@
+#include <volk.h>
+
+int main(void)
+{
+	return volkInitialize() != VK_SUCCESS;
+}
