From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] keycloak.plugins: factor out shared netzbegruenung MFA builder
Date: Tue, 14 Jul 2026 09:38:51 +0000
Message-ID: <541744.patch.b8e3bc8ec68b@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744/commits/b8e3bc8ec68bdff655707bc8589e7b71abe37828
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ke/keycloak/all-plugins.nix      | 24 ++++++++--
 .../default.nix                               | 46 ------------------
 .../default.nix                               | 46 ------------------
 .../default.nix                               | 46 ------------------
 .../default.nix                               | 46 ------------------
 .../ke/keycloak/netzbegruenung-mfa-plugin.nix | 48 +++++++++++++++++++
 6 files changed, 68 insertions(+), 188 deletions(-)
 delete mode 100644 pkgs/by-name/ke/keycloak/keycloak-2fa-app-authenticator/default.nix
 delete mode 100644 pkgs/by-name/ke/keycloak/keycloak-2fa-email-authenticator/default.nix
 delete mode 100644 pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
 delete mode 100644 pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
 create mode 100644 pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index e6a04c47883c..44d35fb4a797 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -8,11 +8,27 @@
 }:
 {
   apple-identity-provider-keycloak = callPackage ./apple-identity-provider-keycloak { };
-  keycloak-2fa-app-authenticator = callPackage ./keycloak-2fa-app-authenticator { };
-  keycloak-2fa-email-authenticator = callPackage ./keycloak-2fa-email-authenticator { };
-  keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
+  keycloak-2fa-app-authenticator = callPackage ./netzbegruenung-mfa-plugin.nix {
+    pname = "keycloak-2fa-app-authenticator";
+    module = "app-authenticator";
+    description = "Keycloak MFA provider connecting a native mobile app for login approval";
+  };
+  keycloak-2fa-email-authenticator = callPackage ./netzbegruenung-mfa-plugin.nix {
+    pname = "keycloak-2fa-email-authenticator";
+    module = "email-authenticator";
+    description = "Keycloak authentication provider for 2FA via email OTP";
+  };
+  keycloak-2fa-sms-authenticator = callPackage ./netzbegruenung-mfa-plugin.nix {
+    pname = "keycloak-2fa-sms-authenticator";
+    module = "sms-authenticator";
+    description = "Keycloak authentication provider for 2FA via SMS";
+  };
   keycloak-discord = callPackage ./keycloak-discord { };
-  keycloak-enforce-mfa-authenticator = callPackage ./keycloak-enforce-mfa-authenticator { };
+  keycloak-enforce-mfa-authenticator = callPackage ./netzbegruenung-mfa-plugin.nix {
+    pname = "keycloak-enforce-mfa-authenticator";
+    module = "enforce-mfa";
+    description = "Keycloak authenticator that enforces MFA";
+  };
   keycloak-home-idp-discovery = callPackage ./keycloak-home-idp-discovery { };
   keycloak-magic-link = callPackage ./keycloak-magic-link { };
   keycloak-orgs = callPackage ./keycloak-orgs { };
diff --git a/pkgs/by-name/ke/keycloak/keycloak-2fa-app-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-2fa-app-authenticator/default.nix
deleted file mode 100644
index ce6690592602..000000000000
--- a/pkgs/by-name/ke/keycloak/keycloak-2fa-app-authenticator/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  maven,
-  lib,
-  fetchFromGitHub,
-}:
-maven.buildMavenPackage (finalAttrs: {
-  pname = "keycloak-2fa-app-authenticator";
-  version = "26.6.5";
-
-  src = fetchFromGitHub {
-    owner = "netzbegruenung";
-    repo = "keycloak-mfa-plugins";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SR0jnnS7zz0c9hyXkNw/p+fT2lfUTzHWDfpIRskSneQ=";
-  };
-
-  mvnHash =
-    let
-      mvnHashes = {
-        "aarch64-darwin" = "sha256-D7inbJCs8r2RWY4TJMmxpiDPxy+o3xvdklzWNd5uZXk=";
-        "aarch64-linux" = "sha256-DS8LfIneN05OG201CK2bIUSV0fSUdku78Vt3FIZFmwQ=";
-        "x86_64-linux" = "sha256-k60cKLwN/VyWrErjIpgOvC+uYNbF2hkmCwO8MFVxvrI=";
-      };
-    in
-    mvnHashes.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 app-authenticator/target/netzbegruenung.app-authenticator-v${finalAttrs.version}.jar \
-      $out/keycloak-2fa-app-authenticator.jar
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/netzbegruenung/keycloak-mfa-plugins";
-    changelog = "https://github.com/netzbegruenung/keycloak-mfa-plugins/releases/tag/v${finalAttrs.version}";
-    description = "Keycloak MFA provider connecting a native mobile app for login approval";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ anish ];
-  };
-})
diff --git a/pkgs/by-name/ke/keycloak/keycloak-2fa-email-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-2fa-email-authenticator/default.nix
deleted file mode 100644
index 310fce1ef208..000000000000
--- a/pkgs/by-name/ke/keycloak/keycloak-2fa-email-authenticator/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  maven,
-  lib,
-  fetchFromGitHub,
-}:
-maven.buildMavenPackage (finalAttrs: {
-  pname = "keycloak-2fa-email-authenticator";
-  version = "26.6.5";
-
-  src = fetchFromGitHub {
-    owner = "netzbegruenung";
-    repo = "keycloak-mfa-plugins";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SR0jnnS7zz0c9hyXkNw/p+fT2lfUTzHWDfpIRskSneQ=";
-  };
-
-  mvnHash =
-    let
-      mvnHashes = {
-        "aarch64-darwin" = "sha256-D7inbJCs8r2RWY4TJMmxpiDPxy+o3xvdklzWNd5uZXk=";
-        "aarch64-linux" = "sha256-DS8LfIneN05OG201CK2bIUSV0fSUdku78Vt3FIZFmwQ=";
-        "x86_64-linux" = "sha256-k60cKLwN/VyWrErjIpgOvC+uYNbF2hkmCwO8MFVxvrI=";
-      };
-    in
-    mvnHashes.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 email-authenticator/target/netzbegruenung.email-authenticator-v${finalAttrs.version}.jar \
-      $out/keycloak-2fa-email-authenticator.jar
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/netzbegruenung/keycloak-mfa-plugins";
-    changelog = "https://github.com/netzbegruenung/keycloak-mfa-plugins/releases/tag/v${finalAttrs.version}";
-    description = "Keycloak authentication provider for 2FA via email OTP";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ anish ];
-  };
-})
diff --git a/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
deleted file mode 100644
index 1012a19a0a6b..000000000000
--- a/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  maven,
-  lib,
-  fetchFromGitHub,
-}:
-maven.buildMavenPackage (finalAttrs: {
-  pname = "keycloak-2fa-sms-authenticator";
-  version = "26.6.5";
-
-  src = fetchFromGitHub {
-    owner = "netzbegruenung";
-    repo = "keycloak-mfa-plugins";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SR0jnnS7zz0c9hyXkNw/p+fT2lfUTzHWDfpIRskSneQ=";
-  };
-
-  mvnHash =
-    let
-      mvnHashes = {
-        "aarch64-darwin" = "sha256-D7inbJCs8r2RWY4TJMmxpiDPxy+o3xvdklzWNd5uZXk=";
-        "aarch64-linux" = "sha256-DS8LfIneN05OG201CK2bIUSV0fSUdku78Vt3FIZFmwQ=";
-        "x86_64-linux" = "sha256-k60cKLwN/VyWrErjIpgOvC+uYNbF2hkmCwO8MFVxvrI=";
-      };
-    in
-    mvnHashes.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 sms-authenticator/target/netzbegruenung.sms-authenticator-v${finalAttrs.version}.jar \
-      $out/keycloak-2fa-sms-authenticator.jar
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/netzbegruenung/keycloak-mfa-plugins";
-    changelog = "https://github.com/netzbegruenung/keycloak-mfa-plugins/releases/tag/v${finalAttrs.version}";
-    description = "Keycloak authentication provider for 2FA via SMS";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ anish ];
-  };
-})
diff --git a/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
deleted file mode 100644
index 8e8d0ed8b847..000000000000
--- a/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  maven,
-  lib,
-  fetchFromGitHub,
-}:
-maven.buildMavenPackage (finalAttrs: {
-  pname = "keycloak-enforce-mfa-authenticator";
-  version = "26.6.5";
-
-  src = fetchFromGitHub {
-    owner = "netzbegruenung";
-    repo = "keycloak-mfa-plugins";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SR0jnnS7zz0c9hyXkNw/p+fT2lfUTzHWDfpIRskSneQ=";
-  };
-
-  mvnHash =
-    let
-      mvnHashes = {
-        "aarch64-darwin" = "sha256-D7inbJCs8r2RWY4TJMmxpiDPxy+o3xvdklzWNd5uZXk=";
-        "aarch64-linux" = "sha256-DS8LfIneN05OG201CK2bIUSV0fSUdku78Vt3FIZFmwQ=";
-        "x86_64-linux" = "sha256-k60cKLwN/VyWrErjIpgOvC+uYNbF2hkmCwO8MFVxvrI=";
-      };
-    in
-    mvnHashes.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 enforce-mfa/target/netzbegruenung.enforce-mfa-v${finalAttrs.version}.jar \
-      $out/keycloak-enforce-mfa-authenticator.jar
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/netzbegruenung/keycloak-mfa-plugins";
-    changelog = "https://github.com/netzbegruenung/keycloak-mfa-plugins/releases/tag/v${finalAttrs.version}";
-    description = "Keycloak authenticator that enforces MFA";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ anish ];
-  };
-})
diff --git a/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix b/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix
new file mode 100644
index 000000000000..47c38b140f9b
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  maven,
+  lib,
+  fetchFromGitHub,
+  pname,
+  module,
+  description,
+}:
+maven.buildMavenPackage (finalAttrs: {
+  inherit pname;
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
+    install -Dm644 ${module}/target/netzbegruenung.${module}-v${finalAttrs.version}.jar $out/${pname}.jar
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/netzbegruenung/keycloak-mfa-plugins";
+    changelog = "https://github.com/netzbegruenung/keycloak-mfa-plugins/releases/tag/v${finalAttrs.version}";
+    inherit description;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ anish ];
+  };
+})
