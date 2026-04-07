From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] nixos/journald: use 'or false' for rsyslogd/syslog-ng reads
Date: Tue, 07 Apr 2026 18:19:47 +0000
Message-ID: <507676.patch.09a455430b90@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/09a455430b9036759dc70f7ea2aeadb62dd5e815
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

journald.nix defaults forwardToSyslog based on rsyslogd/syslog-ng
enable state. Guard so it works without those modules.
---
 nixos/modules/system/boot/systemd/journald.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index 4fa91c66d6b1..404df7bfdaea 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -105,7 +105,7 @@ in
     };
 
     services.journald.forwardToSyslog = lib.mkOption {
-      default = config.services.rsyslogd.enable || config.services.syslog-ng.enable;
+      default = (config.services.rsyslogd.enable or false) || (config.services.syslog-ng.enable or false);
       defaultText = lib.literalExpression "services.rsyslogd.enable || services.syslog-ng.enable";
       type = lib.types.bool;
       description = ''
