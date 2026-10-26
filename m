From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: fix Vulkan loader lookup in VBoxDxVk
Date: Mon, 26 Oct 2026 06:29:57 +0000
Message-ID: <579100.patch.57c7e1e074c3@nixpkgs.nixlore.dev>
In-Reply-To: <579100@nixpkgs.nixlore.dev>
References: <579100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579100/commits/57c7e1e074c399443d2c256a82f0c4cae5d3f959
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virtualbox/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 43df9e9f3834..ca422a6a54ce 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -43,6 +43,7 @@
   xz,
   yasm,
   glslang,
+  vulkan-loader,
   wrapGAppsHook3,
   nixosTests,
   # If open-watcom-bin is not passed, VirtualBox will fall back to use
@@ -399,6 +400,12 @@ stdenv.mkDerivation (finalAttrs: {
       wrapQtApp $out/libexec/virtualbox/VirtualBoxVM
     '';
 
+  postFixup = optionalString stdenv.hostPlatform.isLinux ''
+    # VBoxDxVk loads Vulkan dynamically; add its path after RPATH shrinking.
+    patchelf --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]} \
+      "$out/libexec/virtualbox/VBoxDxVk.so"
+  '';
+
   passthru = {
     inherit extensionPack; # for inclusion in profile to prevent gc
     tests = nixosTests.virtualbox;
