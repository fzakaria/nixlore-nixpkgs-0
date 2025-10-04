From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redmine: Deduplicate permissions handling of config dir
Date: Sat, 04 Oct 2025 11:09:10 +0000
Message-ID: <448517.patch.011eb1881073@nixpkgs.nixlore.dev>
In-Reply-To: <448517@nixpkgs.nixlore.dev>
References: <448517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448517/commits/011eb188107305dcefb33fdb475413d247ac3772
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Permissions are handled by systemd tmpfile rules, which makes it
unnecessary to do that in the service preStart phase as well. So drop
it.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 30d0278f45e7..a07aaed3f428 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -400,8 +400,6 @@ in
         find "${cfg.stateDir}/config" ! -name "secret_token.rb" -type f -exec rm -f {} +
         cp -r ${cfg.package}/share/redmine/config.dist/* "${cfg.stateDir}/config/"
 
-        chmod -R u+w "${cfg.stateDir}/config"
-
         # link in the application configuration
         ln -fs ${configurationYml} "${cfg.stateDir}/config/configuration.yml"
 
