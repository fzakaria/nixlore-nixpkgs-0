From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/61] nixos/systemd/tpm2: initrd.systemd.enable -> initrd.enable
Date: Mon, 12 Oct 2026 01:06:02 +0000
Message-ID: <573038.patch.a6453b8e28dd@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/a6453b8e28ddc78224fd2ef2bdeb1ff590399776
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/tpm2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/tpm2.nix b/nixos/modules/system/boot/systemd/tpm2.nix
index ef8005400e38..9adbb885fffd 100644
--- a/nixos/modules/system/boot/systemd/tpm2.nix
+++ b/nixos/modules/system/boot/systemd/tpm2.nix
@@ -81,7 +81,7 @@
       let
         cfg = config.boot.initrd.systemd;
       in
-      lib.mkIf (cfg.enable && cfg.tpm2.enable) {
+      lib.mkIf (config.boot.initrd.enable && cfg.tpm2.enable) {
         boot.initrd.systemd.additionalUpstreamUnits = [
           "tpm2.target"
           "systemd-tpm2-setup-early.service"
@@ -107,7 +107,7 @@
       let
         cfg = config.boot.initrd.systemd;
       in
-      lib.mkIf (cfg.enable && cfg.tpm2.enable && cfg.tpm2.pcrphases.enable) {
+      lib.mkIf (config.boot.initrd.enable && cfg.tpm2.enable && cfg.tpm2.pcrphases.enable) {
         boot.initrd.systemd.additionalUpstreamUnits = [
           "systemd-pcrphase-initrd.service"
         ];
@@ -119,7 +119,7 @@
       let
         cfg = config.boot.initrd.systemd;
       in
-      lib.mkIf (cfg.enable && cfg.tpm2.enable && cfg.tpm2.pcrosseparator.enable) {
+      lib.mkIf (config.boot.initrd.enable && cfg.tpm2.enable && cfg.tpm2.pcrosseparator.enable) {
         boot.initrd.systemd.additionalUpstreamUnits = [
           "systemd-pcrosseparator.service"
         ];
