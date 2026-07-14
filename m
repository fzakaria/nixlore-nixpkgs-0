From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] keycloak.plugins.keycloak-enforce-mfa-authenticator: 26.4.10 -> 26.6.5
Date: Tue, 14 Jul 2026 09:38:42 +0000
Message-ID: <541744.patch.b0ec0535e11d@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744/commits/b0ec0535e11d6d0af6128500ad3792ddeeae03d5
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../default.nix                               | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
index cbbc5e58a903..8e8d0ed8b847 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-enforce-mfa-authenticator/default.nix
@@ -4,39 +4,43 @@
   lib,
   fetchFromGitHub,
 }:
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-enforce-mfa-authenticator";
-  version = "26.4.10";
+  version = "26.6.5";
 
   src = fetchFromGitHub {
     owner = "netzbegruenung";
     repo = "keycloak-mfa-plugins";
-    tag = "v${version}";
-    hash = "sha256-J7t/SRfK/LTcW7Y+D6bkHcXK+lKqUYLEqSpNWJUC3kQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SR0jnnS7zz0c9hyXkNw/p+fT2lfUTzHWDfpIRskSneQ=";
   };
 
   mvnHash =
     let
       mvnHashes = {
-        "aarch64-darwin" = "sha256-eRlu24SYe+PBOTKoAQPd5MoM7VUxHZx4/uiW6mV2PZI=";
-        "aarch64-linux" = "sha256-4P9qM3X99dEy3ssr1+vp65QUJikRfE4EoK6LOta9IFs=";
-        "x86_64-linux" = "sha256-wxgEHC1xJahyoizozvRfRZAWTjrYmYNM42yk+ZRke5A=";
+        "aarch64-darwin" = "sha256-D7inbJCs8r2RWY4TJMmxpiDPxy+o3xvdklzWNd5uZXk=";
+        "aarch64-linux" = "sha256-DS8LfIneN05OG201CK2bIUSV0fSUdku78Vt3FIZFmwQ=";
+        "x86_64-linux" = "sha256-k60cKLwN/VyWrErjIpgOvC+uYNbF2hkmCwO8MFVxvrI=";
       };
     in
     mvnHashes.${stdenv.hostPlatform.system}
       or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     runHook preInstall
-    install -Dm644 enforce-mfa/target/netzbegruenung.enforce-mfa-v${version}.jar \
+    install -Dm644 enforce-mfa/target/netzbegruenung.enforce-mfa-v${finalAttrs.version}.jar \
       $out/keycloak-enforce-mfa-authenticator.jar
     runHook postInstall
   '';
 
   meta = {
     homepage = "https://github.com/netzbegruenung/keycloak-mfa-plugins";
+    changelog = "https://github.com/netzbegruenung/keycloak-mfa-plugins/releases/tag/v${finalAttrs.version}";
     description = "Keycloak authenticator that enforces MFA";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ anish ];
   };
-}
+})
