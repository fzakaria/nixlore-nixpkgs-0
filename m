From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/56] {qemu,vz}-vm: share store registration info
Date: Sat, 19 Sep 2026 18:28:21 +0000
Message-ID: <565007.patch.32d95359f0a2@nixpkgs.nixlore.dev>
In-Reply-To: <565007@nixpkgs.nixlore.dev>
References: <565007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565007/commits/32d95359f0a224eaf2f52533f28fc70608224c3a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6-sol medium
---
 nixos/lib/store-registration-info.nix    | 12 ++++++++++++
 nixos/modules/virtualisation/qemu-vm.nix | 10 ++++++++--
 nixos/modules/virtualisation/vz-vm.nix   | 10 ++++++++--
 3 files changed, 28 insertions(+), 4 deletions(-)
 create mode 100644 nixos/lib/store-registration-info.nix

diff --git a/nixos/lib/store-registration-info.nix b/nixos/lib/store-registration-info.nix
new file mode 100644
index 000000000000..33655062def7
--- /dev/null
+++ b/nixos/lib/store-registration-info.nix
@@ -0,0 +1,12 @@
+{
+  hostPkgs,
+  rootPaths,
+}:
+
+let
+  regInfo = hostPkgs.closureInfo { inherit rootPaths; };
+in
+{
+  inherit regInfo;
+  regInfoPath = "/nix/.ro-store/${baseNameOf regInfo}/registration";
+}
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index c944f189d511..629fe868cecd 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -350,8 +350,14 @@ let
         "$@"
   '';
 
-  regInfo = hostPkgs.closureInfo { rootPaths = config.virtualisation.additionalPaths; };
-  regInfoPath = "/nix/.ro-store/${baseNameOf regInfo}/registration";
+  inherit
+    (import ../../lib/store-registration-info.nix {
+      inherit hostPkgs;
+      rootPaths = config.virtualisation.additionalPaths;
+    })
+    regInfo
+    regInfoPath
+    ;
   regInfoParam = optionalString (
     cfg.useNixStoreImage || cfg.mountHostNixStore
   ) " regInfo=${regInfoPath}";
diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
index d05d016bf256..c993e4a267ff 100644
--- a/nixos/modules/virtualisation/vz-vm.nix
+++ b/nixos/modules/virtualisation/vz-vm.nix
@@ -13,8 +13,14 @@ let
 
   hostPkgs = cfg.host.pkgs;
 
-  regInfo = hostPkgs.closureInfo { rootPaths = cfg.additionalPaths; };
-  regInfoPath = "/nix/.ro-store/${baseNameOf regInfo}/registration";
+  inherit
+    (import ../../lib/store-registration-info.nix {
+      inherit hostPkgs;
+      rootPaths = cfg.additionalPaths;
+    })
+    regInfo
+    regInfoPath
+    ;
 
   # Host-built erofs store image, named by closure hash so only a changed guest rebuilds it.
   # A derivation is not an option: it would need the Linux builder this VM provides.
