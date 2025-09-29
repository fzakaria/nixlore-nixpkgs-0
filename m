From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lldap: wait for the database to be up
Date: Mon, 29 Sep 2025 12:34:27 +0000
Message-ID: <447164.patch.3c2a58c656d0@nixpkgs.nixlore.dev>
In-Reply-To: <447164@nixpkgs.nixlore.dev>
References: <447164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447164/commits/3c2a58c656d0bf523baba4dff9e95901bda8b853
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/lldap.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index e21deef91f33..9494e6566ffe 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -208,7 +208,13 @@ in
     systemd.services.lldap = {
       description = "Lightweight LDAP server (lldap)";
       wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
+      after = [
+        "network-online.target"
+
+        # prevent races with database creation
+        "mysql.service"
+        "postgresql.target"
+      ];
       wantedBy = [ "multi-user.target" ];
       # lldap defaults to a hardcoded `jwt_secret` value if none is provided, which is bad, because
       # an attacker could create a valid admin jwt access token fairly trivially.
