From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fail2ban: fix string jail filters being ignored
Date: Tue, 08 Dec 2026 23:05:29 +0000
Message-ID: <599622.patch.60163590b768@nixpkgs.nixlore.dev>
In-Reply-To: <599622@nixpkgs.nixlore.dev>
References: <599622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599622/commits/60163590b7684e39dc8990d43740dee90c3491b1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkJailConfig` referred to `filter`, which resolved to `lib.filter`
(first implicitly via `with lib;`, then explicitly since
f22a652424ab579c3e90fb7c948dcb4c44a69d72) instead of `attrs.filter`.
Since that is a function, the `isString` check was always false and
string filters such as `"dovecot[mode=aggressive]"` were silently
replaced by the jail name.

Assisted-by: claude-opus-5-5
---
 nixos/modules/services/security/fail2ban.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 0d4ebc3dd956..bf7109b8b2ee 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -17,7 +17,7 @@ let
     name: attrs:
     lib.optionalAttrs (name != "DEFAULT") { inherit (attrs) enabled; }
     // lib.optionalAttrs (attrs.filter != null) {
-      filter = if (builtins.isString lib.filter) then lib.filter else name;
+      filter = if builtins.isString attrs.filter then attrs.filter else name;
     }
     // attrs.settings;
 
