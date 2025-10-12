From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.virtualboxGuestAdditions: Add depmod config
Date: Sun, 12 Oct 2025 02:31:07 +0000
Message-ID: <451212.patch.69589546bf44@nixpkgs.nixlore.dev>
In-Reply-To: <451212@nixpkgs.nixlore.dev>
References: <451212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451212/commits/69589546bf4442f0b5687557b34ad493e3efa68b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 3rdparty VirtualBox guest kernel modules conflict with the ones in
the mainline Linux kernel, which is why the mainline modules are not
enabled in the NixOS kernel configuration. In order to resolve the
conflict, add a configuration for depmod allowing to override the
search paths for these modules. So, if this package is added to
`boot.extraModulePackages` then depmod will read the configuration and
it will use these modules instead of the mainline ones.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../virtualization/virtualbox/guest-additions/default.nix  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 642a4f59c770..741aa1295a64 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -4,6 +4,7 @@
   callPackage,
   lib,
   dbus,
+  kmod,
   xorg,
   zlib,
   patchelf,
@@ -81,6 +82,7 @@ stdenv.mkDerivation {
     patchelf
     makeWrapper
     virtualBoxNixGuestAdditionsBuilder
+    kmod
   ]
   ++ kernel.moduleBuildDependencies;
 
@@ -140,6 +142,11 @@ stdenv.mkDerivation {
     # libGL.so (which we can't), and Oracle doesn't plan on supporting libglvnd
     # either. (#18457)
 
+    mkdir -p $out/etc/depmod.d
+    for mod in $out/lib/modules/*/misc/*; do
+      echo "override $(modinfo -F name "$mod") * misc" >> $out/etc/depmod.d/vbox.conf
+    done
+
     runHook postInstall
   '';
 
