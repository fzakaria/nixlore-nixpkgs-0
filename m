From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] keycloak.plugins.keycloak-magic-link: 0.52 -> 0.74
Date: Tue, 14 Jul 2026 09:38:43 +0000
Message-ID: <541744.patch.c76151c22593@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744/commits/c76151c2259356feb9b1d40d9af3a7f23d3fb660
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../keycloak/keycloak-magic-link/default.nix  | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
index 5db1733749cb..4e5729d1756f 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
@@ -4,22 +4,28 @@
   maven,
   nix-update-script,
 }:
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-magic-link";
-  version = "0.52";
+  version = "0.74";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-magic-link";
-    tag = "v${version}";
-    hash = "sha256-giKhcK/bRSYUfix0ttuk9gs2q3A+4dDlayN15tuJhcY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aOYtNqznubfCbErXaWq4vUDEN3Im+7aEtF/1hnAPA7M=";
   };
 
-  mvnHash = "sha256-x9o83Azzep27jQXjxJoTga6B+mELSAtho568yHKz42k=";
+  mvnHash = "sha256-nSJvNSgo1gftGYmx0lFXHIeIhpZ+Ph1KvOHz8jF3voE=";
+
+  # skip the spotless git check and sandbox-incompatible unit tests
+  mvnParameters = "-DskipTests -Dspotless.check.skip=true";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   installPhase = ''
     runHook preInstall
-    install -Dm644 target/keycloak-magic-link-${version}.jar $out/keycloak-magic-link-${version}.jar
+    install -Dm644 target/keycloak-magic-link-${finalAttrs.version}.jar $out/keycloak-magic-link-${finalAttrs.version}.jar
     runHook postInstall
   '';
 
@@ -27,6 +33,7 @@ maven.buildMavenPackage rec {
 
   meta = {
     homepage = "https://github.com/p2-inc/keycloak-magic-link";
+    changelog = "https://github.com/p2-inc/keycloak-magic-link/releases/tag/v${finalAttrs.version}";
     description = "Magic Link Authentication for Keycloak";
     license = lib.licenses.elastic20;
     maintainers = with lib.maintainers; [
@@ -34,4 +41,4 @@ maven.buildMavenPackage rec {
       anish
     ];
   };
-}
+})
