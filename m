From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] keycloak.plugins.keycloak-remember-me-authenticator: fix build with maven 3.9.16
Date: Tue, 14 Jul 2026 09:38:46 +0000
Message-ID: <541744.patch.21933a219ef5@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744/commits/21933a219ef51e262949dd851b3e3905d48e495c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../default.nix                                 | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
index bfca258c77d6..fbe119d2639f 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
@@ -2,30 +2,37 @@
   maven,
   lib,
   fetchFromGitHub,
+  nix-update-script,
 }:
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-remember-me-authenticator";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "Herdo";
     repo = "keycloak-remember-me-authenticator";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zIFWbv02wbf3D6Weyc8N4YM+fFFxnve0ti5yS52KN3c=";
   };
 
-  mvnHash = "sha256-9wvBTA9RYPJz9zeimo4tmEjoHfKVGtPPAdNTe5BKdOs=";
+  mvnHash = "sha256-Dqz6CTJaSdv0rVlzw3HzyUVkVqM4DMBrnjRMfmcK92E=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 -t "$out" target/keycloak-remember-me-authenticator-${version}.jar
+    install -Dm444 -t "$out" target/keycloak-remember-me-authenticator-${finalAttrs.version}.jar
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/Herdo/keycloak-remember-me-authenticator";
+    changelog = "https://github.com/Herdo/keycloak-remember-me-authenticator/releases/tag/v${finalAttrs.version}";
     description = "Custom authenticator for remembering the user logging in, even if no \"Remember me\" flag is set";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ anish ];
   };
-}
+})
