From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gns3-server: add darwin support
Date: Tue, 10 Nov 2026 16:41:00 +0000
Message-ID: <586239.patch.99aa1da0e19e@nixpkgs.nixlore.dev>
In-Reply-To: <586239@nixpkgs.nixlore.dev>
References: <586239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586239/commits/99aa1da0e19e23385b13f0bfb0745d668e5ff975
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker and IOU are Linux-only upstream, so the static BusyBox and
util-linux are only needed on Linux. Allow local networking for the
aiohttp test servers and skip the Docker/IOU tests on Darwin.
---
 pkgs/by-name/gn/gns3-server/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gn/gns3-server/package.nix b/pkgs/by-name/gn/gns3-server/package.nix
index 88512e10e4a6..5ca8dc6e3ebb 100644
--- a/pkgs/by-name/gn/gns3-server/package.nix
+++ b/pkgs/by-name/gn/gns3-server/package.nix
@@ -31,8 +31,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-jLDD2sVWwVBjXv6tvxyYDwo2wEdzoH5uUjXc0IpZSq0=";
   };
 
-  # GNS3 2.2 requires a static BusyBox for the Docker integration
-  prePatch = ''
+  # GNS3 2.2 requires a static BusyBox for the Docker integration (Linux-only)
+  prePatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     cp ${busybox-static}/bin/busybox gns3server/compute/docker/resources/bin/busybox
   '';
 
@@ -64,8 +64,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rm $out/bin/gns3loopback
   '';
 
-  # util-linux (script program) is required for Docker support
-  makeWrapperArgs = [
+  # util-linux (script program) is required for Docker support (Linux-only)
+  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     "--suffix"
     "PATH"
     ":"
@@ -88,6 +88,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # fails on ofborg because of lack of cpu vendor information
     "tests/controller/gns3vm/test_virtualbox_gns3_vm.py::test_cpu_vendor_id"
     "tests/controller/test_project.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Docker and IOU are only supported on Linux
+    "tests/compute/docker/test_docker_vm.py"
+    "tests/handlers/api/compute/test_capabilities.py"
+    "tests/handlers/api/compute/test_docker.py"
+    "tests/handlers/api/compute/test_iou.py"
   ];
 
   passthru = {
@@ -109,6 +116,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Graphical Network Simulator 3 server";
     longDescription = ''
@@ -119,7 +128,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://www.gns3.com/";
     changelog = "https://github.com/GNS3/gns3-server/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ anthonyroussel ];
     mainProgram = "gns3server";
   };
