From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/roundcube: fix missing pspell dictionaries during setup
Date: Sat, 21 Feb 2026 13:37:10 +0000
Message-ID: <492774.patch.eed461a52523@nixpkgs.nixlore.dev>
In-Reply-To: <492774@nixpkgs.nixlore.dev>
References: <492774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492774/commits/eed461a52523a18858e916ddd8d348af8d38f8ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the ASPELL_CONF is set for phpfpm-roundcube, it is missing from
the roundcube-setup service, making setup throw a warning.
This commit ensures the environment variables are aligned between the
two.

(cherry picked from commit 2696c545741ae5f6d09fe69f93f1ef6c9144ab2a)
---
 nixos/modules/services/mail/roundcube.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index b979cdd657ba..fe1eacafebbd 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -10,6 +10,10 @@ let
   localDB = cfg.database.host == "localhost";
   user = cfg.database.username;
   phpWithPspell = pkgs.php83.withExtensions ({ enabled, all }: [ all.pspell ] ++ enabled);
+
+  env = {
+    ASPELL_CONF = "dict-dir ${pkgs.aspellWithDicts (_: cfg.dicts)}/lib/aspell";
+  };
 in
 {
   options.services.roundcube = {
@@ -263,7 +267,7 @@ in
         "catch_workers_output" = true;
       };
       phpPackage = phpWithPspell;
-      phpEnv.ASPELL_CONF = "dict-dir ${pkgs.aspellWithDicts (_: cfg.dicts)}/lib/aspell";
+      phpEnv = env;
     };
     systemd.services.phpfpm-roundcube.after = [ "roundcube-setup.service" ];
 
@@ -282,6 +286,8 @@ in
         after = [ "network-online.target" ];
         wantedBy = [ "multi-user.target" ];
 
+        environment = env;
+
         path = [
           (if localDB then config.services.postgresql.package else pkgs.postgresql)
         ];
