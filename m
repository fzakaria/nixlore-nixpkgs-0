From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] keycloak.plugins.keycloak-secrets-vault-provider: add to all-plugins
Date: Tue, 27 Jan 2026 19:28:30 +0000
Message-ID: <484481.patch.eb7a837ceca2@nixpkgs.nixlore.dev>
In-Reply-To: <484481@nixpkgs.nixlore.dev>
References: <484481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484481/commits/eb7a837ceca2ab992839b772e12d11e49ba7247c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b624ba2d84bf7bee8e9a127d450f7a408274ff36)
---
 maintainers/maintainer-list.nix                      | 12 ++++++------
 pkgs/by-name/ke/keycloak/all-plugins.nix             |  1 +
 .../keycloak-secrets-vault-provider/default.nix      |  7 ++++---
 3 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a34fa42c56c3..488c958ff031 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12056,12 +12056,6 @@
     githubId = 1198065;
     name = "Jeffrey David Johnson";
   };
-  jefflabonte = {
-    email = "jean-francois.labonte@brightonlabs.ai";
-    github = "JeffLabonte";
-    githubId = 9425955;
-    name = "Jean-François Labonté";
-  };
   jefferyoo = {
     email = "oojefferywm@proton.me";
     github = "jefferyoo";
@@ -12069,6 +12063,12 @@
     name = "Jeffery Oo";
     keys = [ { fingerprint = "7129 408E 3D97 47EB FCE1  A6D5 1999 2BEC E706 CC59"; } ];
   };
+  jefflabonte = {
+    email = "jean-francois.labonte@brightonlabs.ai";
+    github = "JeffLabonte";
+    githubId = 9425955;
+    name = "Jean-François Labonté";
+  };
   jemand771 = {
     email = "willy@jemand771.net";
     github = "jemand771";
diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index 96e6e248fd96..99f123433053 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -14,6 +14,7 @@
   keycloak-orgs = callPackage ./keycloak-orgs { };
   keycloak-remember-me-authenticator = callPackage ./keycloak-remember-me-authenticator { };
   keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth { };
+  keycloak-secrets-vault-provider = callPackage ./keycloak-secrets-vault-provider { };
   scim-for-keycloak = callPackage ./scim-for-keycloak { };
   scim-keycloak-user-storage-spi = callPackage ./scim-keycloak-user-storage-spi { };
 
diff --git a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
index dec3efe0ac68..a229310c9c8f 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
@@ -16,8 +16,6 @@ maven.buildMavenPackage rec {
 
   mvnHash = "sha256-AJwt6JnNAffXzazWI2fIUMp5j/Fm5LRhO31bOUOl7g0=";
 
-  mvnParameters = "-Dmaven.test.skip";
-
   installPhase = ''
     runHook preInstall
     install -Dm644 target/secrets-provider-${version}.jar $out/share/java/keycloak/keycloak-secrets-vault-provider.jar
@@ -28,6 +26,9 @@ maven.buildMavenPackage rec {
     homepage = "https://github.com/Nordix/keycloak-secrets-vault-provider";
     description = "Keycloak Vault SPI provider for OpenBao and HashiCorp Vault";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ krit ];
+    maintainers = with lib.maintainers; [
+      krit
+      anish
+    ];
   };
 }
