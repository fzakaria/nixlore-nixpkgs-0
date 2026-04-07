From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/48] nixos/filesystems: use 'or false' for boot.isContainer reads
Date: Tue, 07 Apr 2026 21:43:19 +0000
Message-ID: <507740.patch.83cd6c0f621c@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/83cd6c0f621c95950e8b06140eaf91bf577067e7
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.isContainer is defined in virtualisation/nixos-containers.nix.
Guard reads so this module works without the containers module loaded.
---
 nixos/modules/tasks/filesystems.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index c2798d38ac02..4e32667c4385 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -552,7 +552,7 @@ in
         ];
       };
     }
-    // optionalAttrs (!config.boot.isContainer) {
+    // optionalAttrs (!(config.boot.isContainer or false)) {
       # systemd-nspawn populates /sys by itself, and remounting it causes all
       # kinds of weird issues (most noticeably, waiting for host disk device
       # nodes).
@@ -565,7 +565,7 @@ in
         ];
       };
     }
-    // optionalAttrs (!config.boot.isNspawnContainer) {
+    // optionalAttrs (!(config.boot.isNspawnContainer or false)) {
       "/proc" = {
         fsType = "proc";
         options = [
