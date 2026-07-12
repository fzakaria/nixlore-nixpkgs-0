From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: allow `systemd reload`ing the service
Date: Sun, 12 Jul 2026 14:23:37 +0000
Message-ID: <541058.patch.493fe388bd9d@nixpkgs.nixlore.dev>
In-Reply-To: <541058@nixpkgs.nixlore.dev>
References: <541058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541058/commits/493fe388bd9d4e537fa9a6c01c1d4fad540e32a9
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cscli routlinely suggests this command to apply changes.
---
 nixos/modules/services/security/crowdsec.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 78d861604dad..28550c464863 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -825,6 +825,7 @@ in
             RestrictSUIDSGID = true;
             ExecReload = [
               " " # This is needed to clear the ExecReload definitions from upstream
+              "${lib.getExe' pkgs.util-linux "kill"} -HUP $MAINPID"
             ];
             ExecStart = [
               " " # This is needed to clear the ExecStart definitions from upstream
