From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] keycloak.plugins.keycloak-2fa-email-authenticator: init at 26.6.5
Date: Tue, 14 Jul 2026 09:38:50 +0000
Message-ID: <541744.patch.523c0c68674c@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744/commits/523c0c68674c758b88907e7a343798c63e2e537c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  1 +
 .../default.nix                               | 46 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-2fa-email-authenticator/default.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index 8d566da979f3..e6a04c47883c 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -9,6 +9,7 @@
 {
   apple-identity-provider-keycloak = callPackage ./apple-identity-provider-keycloak { };
   keycloak-2fa-app-authenticator = callPackage ./keycloak-2fa-app-authenticator { };
+  keycloak-2fa-email-authenticator = callPackage ./keycloak-2fa-email-authenticator { };
   keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
   keycloak-discord = callPackage ./keycloak-discord { };
   keycloak-enforce-mfa-authenticator = callPackage ./keycloak-enforce-mfa-authenticator { };
diff --git a/pkgs/by-name/ke/keycloak/keycloak-2fa-email-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-2fa-email-authenticator/default.nix
new file mode 100644
index 000000000000..310fce1ef208
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-2fa-email-authenticator/default.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  maven,
+  lib,
+  fetchFromGitHub,
+}:
+maven.buildMavenPackage (finalAttrs: {
+  pname = "keycloak-2fa-email-authenticator";
+  version = "26.6.5";
+
+  src = fetchFromGitHub {
+    owner = "netzbegruenung";
+    repo = "keycloak-mfa-plugins";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SR0jnnS7zz0c9hyXkNw/p+fT2lfUTzHWDfpIRskSneQ=";
+  };
+
+  mvnHash =
+    let
+      mvnHashes = {
+        "aarch64-darwin" = "sha256-D7inbJCs8r2RWY4TJMmxpiDPxy+o3xvdklzWNd5uZXk=";
+        "aarch64-linux" = "sha256-DS8LfIneN05OG201CK2bIUSV0fSUdku78Vt3FIZFmwQ=";
+        "x86_64-linux" = "sha256-k60cKLwN/VyWrErjIpgOvC+uYNbF2hkmCwO8MFVxvrI=";
+      };
+    in
+    mvnHashes.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 email-authenticator/target/netzbegruenung.email-authenticator-v${finalAttrs.version}.jar \
+      $out/keycloak-2fa-email-authenticator.jar
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/netzbegruenung/keycloak-mfa-plugins";
+    changelog = "https://github.com/netzbegruenung/keycloak-mfa-plugins/releases/tag/v${finalAttrs.version}";
+    description = "Keycloak authentication provider for 2FA via email OTP";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ anish ];
+  };
+})
