From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] junixsocket-mysql: init at 2.10.1
Date: Wed, 18 Mar 2026 20:54:48 +0000
Message-ID: <501144.patch.9509f859d6c0@nixpkgs.nixlore.dev>
In-Reply-To: <501144@nixpkgs.nixlore.dev>
References: <501144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501144/commits/9509f859d6c00e09e3f62137a9b31c3a6b1ac006
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ju/junixsocket-mysql/package.nix | 14 ++++++++++++++
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  6 ++++--
 2 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ju/junixsocket-mysql/package.nix

diff --git a/pkgs/by-name/ju/junixsocket-mysql/package.nix b/pkgs/by-name/ju/junixsocket-mysql/package.nix
new file mode 100644
index 000000000000..8118f1f4ee9e
--- /dev/null
+++ b/pkgs/by-name/ju/junixsocket-mysql/package.nix
@@ -0,0 +1,14 @@
+{
+  fetchMavenArtifact,
+  junixsocket-common,
+}:
+
+fetchMavenArtifact {
+  groupId = "com.kohlschutter.junixsocket";
+  artifactId = "junixsocket-mysql";
+  inherit (junixsocket-common) version;
+  hash = "sha256-3xn34WCEO6lZUlnl6eKS5sITz3ihCqQWLSRKngxje30=";
+  meta = junixsocket-common.meta // {
+    description = "MySQL Connector/J socket factory for Unix domain socket connections via junixsocket";
+  };
+}
diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index 3028baf92bba..7c3d935861e9 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -5,6 +5,7 @@
   fetchMavenArtifact,
   junixsocket-common,
   junixsocket-native-common,
+  junixsocket-mysql,
 }:
 {
   apple-identity-provider-keycloak = callPackage ./apple-identity-provider-keycloak { };
@@ -36,10 +37,11 @@
   keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth { };
   keycloak-secrets-vault-provider = callPackage ./keycloak-secrets-vault-provider { };
 
-  # junixsocket provides Unix domain socket support for JDBC connections,
-  # which is required for connecting to PostgreSQL via Unix socket.
+  # junixsocket provides Unix domain socket support for JDBC connections to
+  # PostgreSQL and MySQL, whose drivers lack native Unix socket support.
   junixsocket-common = junixsocket-common.passthru.jar;
   junixsocket-native-common = junixsocket-native-common.passthru.jar;
+  junixsocket-mysql = junixsocket-mysql.passthru.jar;
 
   # These could theoretically be used by something other than Keycloak, but
   # there are no other quarkus apps in nixpkgs (as of 2023-08-21)
