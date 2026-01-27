From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] keycloak.plugins.keycloak-orgs: init at 0.126
Date: Tue, 27 Jan 2026 19:28:24 +0000
Message-ID: <484481.patch.d51c669e7263@nixpkgs.nixlore.dev>
In-Reply-To: <484481@nixpkgs.nixlore.dev>
References: <484481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484481/commits/d51c669e7263d1bd9de029a183019e1d5798df3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6603049592855d5eb031531ded1c1255d1a3d81c)
---
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  1 +
 .../ke/keycloak/keycloak-orgs/default.nix     | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index b43bb1f92ec8..abeee8502f2f 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -15,6 +15,7 @@
   keycloak-remember-me-authenticator = callPackage ./keycloak-remember-me-authenticator { };
   keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
   keycloak-enforce-mfa-authenticator = callPackage ./keycloak-enforce-mfa-authenticator { };
+  keycloak-orgs = callPackage ./keycloak-orgs { };
 
   # junixsocket provides Unix domain socket support for JDBC connections,
   # which is required for connecting to PostgreSQL via Unix socket.
diff --git a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
new file mode 100644
index 000000000000..43dfe7918cb6
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
@@ -0,0 +1,34 @@
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+}:
+maven.buildMavenPackage rec {
+  pname = "keycloak-orgs";
+  version = "0.126";
+
+  src = fetchFromGitHub {
+    owner = "p2-inc";
+    repo = "keycloak-orgs";
+    tag = "v${version}";
+    hash = "sha256-AQvIkmm8YJoNMcN+85OEbBud7YDLAlk5NfC05js1k2Y=";
+  };
+
+  mvnHash = "sha256-lq3N0XBRyR9I6U0gvjsjJ9r6fZINSsTWAMvdDEIsT0g=";
+
+  # Tell buildnumber-maven-plugin to use a fallback value because git/.git aren't present
+  mvnParameters = "-Dmaven.buildNumber.revisionOnScmFailure=v${version} -DskipTests";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 target/keycloak-orgs-${version}.jar $out/share/java/keycloak/keycloak-orgs.jar
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/p2-inc/keycloak-orgs";
+    description = "Multi-tenancy on a single Keycloak realm via first-class organization objects";
+    license = lib.licenses.elastic20;
+    maintainers = with lib.maintainers; [ anish ];
+  };
+}
