From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] nixos/timesyncd: use 'or false' for boot.isContainer reads
Date: Tue, 07 Apr 2026 18:19:45 +0000
Message-ID: <507676.patch.b52856ae68c7@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/b52856ae68c73d9c81661fec9741a9710f62c7fe
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.isContainer is defined in virtualisation/nixos-containers.nix.
Guard reads so this module works without the containers module loaded.
---
 nixos/modules/system/boot/timesyncd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
index ec1deeaad49f..7ed749376677 100644
--- a/nixos/modules/system/boot/timesyncd.nix
+++ b/nixos/modules/system/boot/timesyncd.nix
@@ -22,8 +22,8 @@ in
 
     services.timesyncd = {
       enable = lib.mkOption {
-        default = !config.boot.isContainer;
-        defaultText = lib.literalExpression "!config.boot.isContainer";
+        default = !(config.boot.isContainer or false);
+        defaultText = lib.literalExpression "!(config.boot.isContainer or false)";
         type = lib.types.bool;
         description = ''
           Enables the systemd NTP client daemon.
