From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] keycloak.plugins.keycloak-secrets-vault-provider: modernize
Date: Tue, 14 Jul 2026 09:38:48 +0000
Message-ID: <541744.patch.bd2940cc0313@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744/commits/bd2940cc0313f090127956e008a748abc24aa1fc
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../keycloak-secrets-vault-provider/default.nix   | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
index fa1c0f7cbee5..bb7cb1df94c6 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
@@ -2,28 +2,35 @@
   maven,
   lib,
   fetchFromGitHub,
+  nix-update-script,
 }:
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-secrets-vault-provider";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "Nordix";
     repo = "keycloak-secrets-vault-provider";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7ttjTm3D+dDiw+00pK4yvDFNCuXFmapPKnOY7vfa2Ac=";
   };
 
   mvnHash = "sha256-AJwt6JnNAffXzazWI2fIUMp5j/Fm5LRhO31bOUOl7g0=";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     runHook preInstall
-    install -Dm644 -t "$out/keycloak-secrets-vault-provider.jar" target/secrets-provider-${version}.jar
+    install -Dm644 -t "$out/keycloak-secrets-vault-provider.jar" target/secrets-provider-${finalAttrs.version}.jar
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/Nordix/keycloak-secrets-vault-provider";
+    changelog = "https://github.com/Nordix/keycloak-secrets-vault-provider/releases/tag/v${finalAttrs.version}";
     description = "Keycloak Vault SPI provider for OpenBao and HashiCorp Vault";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
@@ -31,4 +38,4 @@ maven.buildMavenPackage rec {
       anish
     ];
   };
-}
+})
