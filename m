From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] keycloak.plugins: make out directory consistent across plugins
Date: Tue, 27 Jan 2026 19:28:31 +0000
Message-ID: <484481.patch.023f9aa89142@nixpkgs.nixlore.dev>
In-Reply-To: <484481@nixpkgs.nixlore.dev>
References: <484481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484481/commits/023f9aa8914217270d55091123a59bfe5e3982fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 781bcf372b51a6c3ee0dfafc097db9e8903df2df)
---
 .../ke/keycloak/keycloak-2fa-sms-authenticator/default.nix      | 2 +-
 pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix        | 2 +-
 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix           | 2 +-
 .../ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix  | 2 +-
 pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix              | 2 +-
 .../ke/keycloak/keycloak-secrets-vault-provider/default.nix     | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
index d910858f0ecb..e456b5f6a83a 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
@@ -30,7 +30,7 @@ maven.buildMavenPackage rec {
   installPhase = ''
     runHook preInstall
     install -Dm644 sms-authenticator/target/netzbegruenung.sms-authenticator-v${version}.jar \
-      $out/share/java/keycloak/keycloak-2fa-sms-authenticator.jar
+      $out/keycloak-2fa-sms-authenticator.jar
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix b/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
index 61f6c1806a0f..2f9d8e722cba 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
@@ -21,7 +21,7 @@ maven.buildMavenPackage rec {
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 target/keycloak-config-cli.jar "$out/keycloak-config-cli.jar"
+    install -Dm444 -t "$out" target/keycloak-config-cli.jar
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index 0e85c71c99a7..ec9958e45260 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -29,7 +29,7 @@ maven.buildMavenPackage rec {
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 target/keycloak-discord-${version}.jar "$out/keycloak-discord-${version}.jar"
+    install -Dm444 -t "$out" target/keycloak-discord-${version}.jar
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
index 2e8ecc4c0287..5a2f0bb9afa7 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
@@ -30,7 +30,7 @@ maven.buildMavenPackage rec {
   installPhase = ''
     runHook preInstall
     install -Dm644 enforce-mfa/target/netzbegruenung.enforce-mfa-v${version}.jar \
-      $out/share/java/keycloak/keycloak-enforce-mfa-authenticator.jar
+      $out/keycloak-enforce-mfa-authenticator.jar
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
index 43dfe7918cb6..ec8c0962bc64 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
@@ -21,7 +21,7 @@ maven.buildMavenPackage rec {
 
   installPhase = ''
     runHook preInstall
-    install -Dm644 target/keycloak-orgs-${version}.jar $out/share/java/keycloak/keycloak-orgs.jar
+    install -Dm644 -t "$out" target/keycloak-orgs-${version}.jar
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
index a229310c9c8f..fa1c0f7cbee5 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage rec {
 
   installPhase = ''
     runHook preInstall
-    install -Dm644 target/secrets-provider-${version}.jar $out/share/java/keycloak/keycloak-secrets-vault-provider.jar
+    install -Dm644 -t "$out/keycloak-secrets-vault-provider.jar" target/secrets-provider-${version}.jar
     runHook postInstall
   '';
 
