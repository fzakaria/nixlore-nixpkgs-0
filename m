From: "Alexander Nikolaev" <alexander.nikolaev@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-store-veritysetup: cover case if systemd is overriden
Date: Mon, 08 Dec 2025 10:49:24 +0000
Message-ID: <468940.patch.ec475624805b@nixpkgs.nixlore.dev>
In-Reply-To: <468940@nixpkgs.nixlore.dev>
References: <468940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468940/commits/ec475624805bdbb57faa5f6aa7a0cfbef60d1d58
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.systemd.package or config.boot.initrd.systemd.package could
be overriden, build nix-store-veritysetup with exactly same systemd
---
 nixos/modules/system/boot/nix-store-veritysetup.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/nix-store-veritysetup.nix b/nixos/modules/system/boot/nix-store-veritysetup.nix
index 6a4d9bd9cc20..ceec59103926 100644
--- a/nixos/modules/system/boot/nix-store-veritysetup.nix
+++ b/nixos/modules/system/boot/nix-store-veritysetup.nix
@@ -7,6 +7,12 @@
 
 let
   cfg = config.boot.initrd.nix-store-veritysetup;
+
+  # nix-store-veritysetup-generator must be build against exactly same systemd that initrd use,
+  # otherwise storePath statement below wouldn't work properly
+  package = pkgs.nix-store-veritysetup-generator.override {
+    systemd = config.boot.initrd.systemd.package;
+  };
 in
 {
   meta.maintainers = with lib.maintainers; [ nikstur ];
@@ -25,8 +31,7 @@ in
 
     boot.initrd.systemd = {
       contents = {
-        "/etc/systemd/system-generators/nix-store-veritysetup-generator".source =
-          "${lib.getExe pkgs.nix-store-veritysetup-generator}";
+        "/etc/systemd/system-generators/nix-store-veritysetup-generator".source = "${lib.getExe package}";
       };
 
       storePaths = [
