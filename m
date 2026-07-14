From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keycloak.plugins.scim-keycloak-user-storage-spi: drop
Date: Tue, 14 Jul 2026 06:54:51 +0000
Message-ID: <541716.patch.05b2a58d0e29@nixpkgs.nixlore.dev>
In-Reply-To: <541716@nixpkgs.nixlore.dev>
References: <541716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541716/commits/05b2a58d0e2914f864b717e8981d39b52fb81d99
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 doc/release-notes/rl-2611.section.md          |  2 ++
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  2 +-
 .../default.nix                               | 35 -------------------
 3 files changed, 3 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index a7f9ec60abfd..4c899ccbbcb6 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -55,6 +55,8 @@
 
 - `keycloak.plugins.scim-for-keycloak` has been removed. The upstream open-source project is [end-of-life](https://github.com/Captain-P-Goldfish/scim-for-keycloak) and its last release targets Keycloak 20, which is incompatible with the packaged Keycloak.
 
+- `keycloak.plugins.scim-keycloak-user-storage-spi` has been removed. Upstream has moved the plugin into Keycloak itself as the experimental `ipatuura` federation provider and no longer maintains the standalone repository.
+
 - `services.mysql` now sets `root@localhost` authentication to `auth_socket` when used with `mysql` or `percona-server`.
   Existing deployments will also be adjusted if possible. See the [security advisory GHSA-6qxx-6rg8-c4p8](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-6qxx-6rg8-c4p8) for more information.
 
diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index 3fad9dfea588..189e58456f67 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -17,7 +17,6 @@
   keycloak-remember-me-authenticator = callPackage ./keycloak-remember-me-authenticator { };
   keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth { };
   keycloak-secrets-vault-provider = callPackage ./keycloak-secrets-vault-provider { };
-  scim-keycloak-user-storage-spi = callPackage ./scim-keycloak-user-storage-spi { };
 
   # junixsocket provides Unix domain socket support for JDBC connections,
   # which is required for connecting to PostgreSQL via Unix socket.
@@ -45,4 +44,5 @@
 // lib.optionalAttrs config.allowAliases {
   keycloak-metrics-spi = throw "keycloak.plugins.keycloak-metrics-spi has been removed in favor of Keycloak's native metrics."; # Added 2026-07-14
   scim-for-keycloak = throw "keycloak.plugins.scim-for-keycloak has been removed as it is end-of-life upstream."; # Added 2026-07-14
+  scim-keycloak-user-storage-spi = throw "keycloak.plugins.scim-keycloak-user-storage-spi has been removed as it is unmaintained upstream."; # Added 2026-07-14
 }
diff --git a/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
deleted file mode 100644
index 63ce83c62778..000000000000
--- a/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  maven,
-}:
-maven.buildMavenPackage rec {
-  pname = "scim-keycloak-user-storage-spi";
-  version = "kc25_0_4";
-
-  src = fetchFromGitHub {
-    owner = "justin-stephenson";
-    repo = "scim-keycloak-user-storage-spi";
-    tag = version;
-    hash = "sha256-xEnYblL5lxs1pebxGy4pXiZrMJT0KwIZqB4dztRyz/A=";
-  };
-
-  mvnHash = "sha256-UUJXHQRqshaMpr4g8m2hdBy/dpl/IImkY+KGnUF1jAs=";
-
-  installPhase = ''
-    install -D "target/scim-user-spi-0.0.1-SNAPSHOT.jar" "$out/scim-user-spi-0.0.1-SNAPSHOT.jar"
-  '';
-
-  meta = {
-    homepage = "https://github.com/justin-stephenson/scim-keycloak-user-storage-spi";
-    description = "Keycloak module that allows for user storage in an external SCIM 2.0 server";
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-    ];
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      s1341
-      anish
-    ];
-  };
-}
