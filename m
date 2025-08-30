From: "Harish Rajagopal" <harish.rajagopals@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow setting user password file with the environment
Date: Sat, 30 Aug 2025 14:47:50 +0000
Message-ID: <438634.patch.b2a2af65e4d3@nixpkgs.nixlore.dev>
In-Reply-To: <438634@nixpkgs.nixlore.dev>
References: <438634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438634/commits/b2a2af65e4d3a28fd9ae66cb5a02937fb0548cf3
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/lldap.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index 3738dba506a7..e21deef91f33 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -175,8 +175,10 @@ in
     assertions = [
       {
         assertion =
-          (cfg.settings.ldap_user_pass_file or null) != null || (cfg.settings.ldap_user_pass or null) != null;
-        message = "lldap: Default admin user password must be set. Please set the `ldap_user_pass` or better the `ldap_user_pass_file` setting.";
+          (cfg.settings.ldap_user_pass_file or null) != null
+          || (cfg.settings.ldap_user_pass or null) != null
+          || (cfg.environment.LLDAP_LDAP_USER_PASS_FILE or null) != null;
+        message = "lldap: Default admin user password must be set. Please set the `ldap_user_pass` or better the `ldap_user_pass_file` setting. Alternatively, you can set the `LLDAP_LDAP_USER_PASS_FILE` environment variable.";
       }
       {
         assertion =
