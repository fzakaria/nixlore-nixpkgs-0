From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/public-inbox: allow null cgit url
Date: Sun, 06 Dec 2026 17:35:57 +0000
Message-ID: <598386.patch.64cdaaaba4c8@nixpkgs.nixlore.dev>
In-Reply-To: <598386@nixpkgs.nixlore.dev>
References: <598386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598386/commits/64cdaaaba4c8b7796dc297c608786eed995464b0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might have local git repos, but no cgit, in which case we only want
to set dir.
---
 nixos/modules/services/mail/public-inbox.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
index 1ae773c35bcd..4a1ded5664d8 100644
--- a/nixos/modules/services/mail/public-inbox.nix
+++ b/nixos/modules/services/mail/public-inbox.nix
@@ -368,7 +368,8 @@ in
             types.submodule {
               freeformType = types.attrsOf iniAtom;
               options.cgitUrl = mkOption {
-                type = types.str;
+                type = with types; nullOr str;
+                default = null;
                 description = "URL of a cgit instance";
               };
               options.dir = mkOption {
