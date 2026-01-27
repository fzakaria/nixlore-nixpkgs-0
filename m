From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] keycloak.plugins.keycloak-2fa-sms-authenticator: init at 26.4.10
Date: Tue, 27 Jan 2026 19:28:22 +0000
Message-ID: <484481.patch.90b0bfb877f2@nixpkgs.nixlore.dev>
In-Reply-To: <484481@nixpkgs.nixlore.dev>
References: <484481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484481/commits/90b0bfb877f2c2bac1c3c2eee4b93067468bfd5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96c7b48bfe67328001e9c132d718b9837d095b58)
---
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  1 +
 .../default.nix                               | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index f000a43a06e7..46198326c172 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -13,6 +13,7 @@
   keycloak-metrics-spi = callPackage ./keycloak-metrics-spi { };
   keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth { };
   keycloak-remember-me-authenticator = callPackage ./keycloak-remember-me-authenticator { };
+  keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
 
   # junixsocket provides Unix domain socket support for JDBC connections,
   # which is required for connecting to PostgreSQL via Unix socket.
diff --git a/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
new file mode 100644
index 000000000000..d910858f0ecb
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  maven,
+  lib,
+  fetchFromGitHub,
+}:
+maven.buildMavenPackage rec {
+  pname = "keycloak-2fa-sms-authenticator";
+  version = "26.4.10";
+
+  src = fetchFromGitHub {
+    owner = "netzbegruenung";
+    repo = "keycloak-mfa-plugins";
+    tag = "v${version}";
+    hash = "sha256-J7t/SRfK/LTcW7Y+D6bkHcXK+lKqUYLEqSpNWJUC3kQ=";
+  };
+
+  mvnHash =
+    let
+      mvnHashes = {
+        "aarch64-darwin" = "sha256-eRlu24SYe+PBOTKoAQPd5MoM7VUxHZx4/uiW6mV2PZI=";
+        "x86_64-darwin" = "sha256-p+XpCjXiEPMJnXIrbD2Qse/csZfv8YZ6h+sNZitCyro=";
+        "aarch64-linux" = "sha256-4P9qM3X99dEy3ssr1+vp65QUJikRfE4EoK6LOta9IFs=";
+        "x86_64-linux" = "sha256-wxgEHC1xJahyoizozvRfRZAWTjrYmYNM42yk+ZRke5A=";
+      };
+    in
+    mvnHashes.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 sms-authenticator/target/netzbegruenung.sms-authenticator-v${version}.jar \
+      $out/share/java/keycloak/keycloak-2fa-sms-authenticator.jar
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/netzbegruenung/keycloak-mfa-plugins";
+    description = "Keycloak authentication provider for 2FA via SMS";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ anish ];
+  };
+}
