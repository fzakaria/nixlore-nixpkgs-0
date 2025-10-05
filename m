From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fail2ban: fix filter
Date: Sun, 05 Oct 2025 10:28:27 +0000
Message-ID: <448805.patch.5181b85a59ab@nixpkgs.nixlore.dev>
In-Reply-To: <448805@nixpkgs.nixlore.dev>
References: <448805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448805/commits/5181b85a59abd0514462866b64a4183537220348
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index e71d04fdef9a..a529380382e9 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -17,7 +17,7 @@ let
     name: attrs:
     lib.optionalAttrs (name != "DEFAULT") { inherit (attrs) enabled; }
     // lib.optionalAttrs (attrs.filter != null) {
-      filter = if (builtins.isString lib.filter) then lib.filter else name;
+      filter = if (builtins.isString lib.filter) then filter else name;
     }
     // attrs.settings;
 
