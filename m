From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/asterisk: fix reloading command
Date: Sun, 17 Aug 2025 18:20:09 +0000
Message-ID: <434522.patch.6ee67461aeff@nixpkgs.nixlore.dev>
In-Reply-To: <434522@nixpkgs.nixlore.dev>
References: <434522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434522/commits/6ee67461aeff03c89038622cafd90b793ed2cc96
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/asterisk.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/asterisk.nix b/nixos/modules/services/networking/asterisk.nix
index 308d594a10da..54d23be5dcb9 100644
--- a/nixos/modules/services/networking/asterisk.nix
+++ b/nixos/modules/services/networking/asterisk.nix
@@ -255,7 +255,7 @@ in
           in
           "${cfg.package}/bin/asterisk -U ${asteriskUser} -C /etc/asterisk/asterisk.conf ${argString} -F";
         ExecReload = ''
-          ${cfg.package}/bin/asterisk -x "core reload"
+          ${cfg.package}/bin/asterisk -C /etc/asterisk/asterisk.conf -x "core reload"
         '';
         Type = "forking";
         PIDFile = "/run/asterisk/asterisk.pid";
