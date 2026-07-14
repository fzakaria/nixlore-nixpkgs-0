From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keycloak.plugins.scim-for-keycloak: drop
Date: Tue, 14 Jul 2026 06:54:50 +0000
Message-ID: <541716.patch.060f9ad2310c@nixpkgs.nixlore.dev>
In-Reply-To: <541716@nixpkgs.nixlore.dev>
References: <541716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541716/commits/060f9ad2310c42358b6226bdc90ca9ed3626aecd
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 doc/release-notes/rl-2611.section.md          |  2 ++
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  2 +-
 .../ke/keycloak/scim-for-keycloak/default.nix | 34 -------------------
 3 files changed, 3 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 177671d046e3..a7f9ec60abfd 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -53,6 +53,8 @@
 
 - `fflogs` has been removed because it was no longer functional. Users should switch to `archon-lite`.
 
+- `keycloak.plugins.scim-for-keycloak` has been removed. The upstream open-source project is [end-of-life](https://github.com/Captain-P-Goldfish/scim-for-keycloak) and its last release targets Keycloak 20, which is incompatible with the packaged Keycloak.
+
 - `services.mysql` now sets `root@localhost` authentication to `auth_socket` when used with `mysql` or `percona-server`.
   Existing deployments will also be adjusted if possible. See the [security advisory GHSA-6qxx-6rg8-c4p8](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-6qxx-6rg8-c4p8) for more information.
 
diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index ca02212b69dc..3fad9dfea588 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -17,7 +17,6 @@
   keycloak-remember-me-authenticator = callPackage ./keycloak-remember-me-authenticator { };
   keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth { };
   keycloak-secrets-vault-provider = callPackage ./keycloak-secrets-vault-provider { };
-  scim-for-keycloak = callPackage ./scim-for-keycloak { };
   scim-keycloak-user-storage-spi = callPackage ./scim-keycloak-user-storage-spi { };
 
   # junixsocket provides Unix domain socket support for JDBC connections,
@@ -45,4 +44,5 @@
 }
 // lib.optionalAttrs config.allowAliases {
   keycloak-metrics-spi = throw "keycloak.plugins.keycloak-metrics-spi has been removed in favor of Keycloak's native metrics."; # Added 2026-07-14
+  scim-for-keycloak = throw "keycloak.plugins.scim-for-keycloak has been removed as it is end-of-life upstream."; # Added 2026-07-14
 }
diff --git a/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix b/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix
deleted file mode 100644
index 0e383a47f89f..000000000000
--- a/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  maven,
-}:
-
-maven.buildMavenPackage rec {
-  pname = "scim-for-keycloak";
-  version = "kc-20-b1"; # When updating also update mvnHash
-
-  src = fetchFromGitHub {
-    owner = "Captain-P-Goldfish";
-    repo = "scim-for-keycloak";
-    tag = version;
-    hash = "sha256-kHjCVkcD8C0tIaMExDlyQmcWMhypisR1nyG93laB8WU=";
-  };
-
-  mvnHash = "sha256-cOuJSU57OuP+U7lI+pDD7g9HPIfZAoDPYLf+eO+XuF4=";
-
-  installPhase = ''
-    install -D "scim-for-keycloak-server/target/scim-for-keycloak-${version}.jar" "$out/scim-for-keycloak-${version}.jar"
-  '';
-
-  meta = {
-    homepage = "https://github.com/Captain-P-Goldfish/scim-for-keycloak";
-    description = "Third party module that extends Keycloak with SCIM functionality";
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryBytecode # dependencies
-    ];
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mkg20001 ];
-  };
-}
