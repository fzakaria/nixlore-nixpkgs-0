From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/postfix: run `postmap` with `-o`
Date: Sun, 22 Nov 2026 09:34:46 +0000
Message-ID: <591665.patch.a86c10d9cc7f@nixpkgs.nixlore.dev>
In-Reply-To: <591665@nixpkgs.nixlore.dev>
References: <591665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591665/commits/a86c10d9cc7f5b014647b8ba50929a5adc701ffe
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have `services.postfix` run `postmap` with `-o` flag, retaining privilege
(when run as root) rather than dropping down to the user that owns its source.
When run from a mounted Nix store, where store ownership is `nobody`, this
ensures `postmap` still has the needed privileges.
Without this, `postmap` then cannot write to `/var/lib/postfix`, and fails.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/modules/services/mail/postfix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index cfc6a08895d1..77cfecee8d4c 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -972,7 +972,7 @@ in
             ${lib.concatStringsSep "\n" (
               lib.mapAttrsToList (to: from: ''
                 ln -sf ${from} /var/lib/postfix/conf/${to}
-                ${lib.getExe' cfg.package "postmap"} /var/lib/postfix/conf/${to}
+                ${lib.getExe' cfg.package "postmap"} -o /var/lib/postfix/conf/${to}
               '') cfg.mapFiles
             )}
 
