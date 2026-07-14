From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] keycloak.plugins.keycloak-discord: fix build with maven 3.9.16
Date: Tue, 14 Jul 2026 09:38:45 +0000
Message-ID: <541744.patch.928ff850cba8@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744/commits/928ff850cba8f7f21971930eb4eb110d435b281b
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../ke/keycloak/keycloak-discord/default.nix   | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index c56f32bcb8d2..3f4bcdc8504b 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -1,30 +1,36 @@
 {
-  stdenv,
   maven,
   lib,
   fetchFromGitHub,
+  nix-update-script,
 }:
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-discord";
   version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "iForged";
     repo = "keycloak-discord";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-xTGXETkE5Ct+h3mYbj3VUoQhi5Wx5oZqz3G1uN0pDns=";
   };
 
-  mvnHash = "sha256-zFsVRFFGrHvTFW6+Y1o2OVFaf34JgqPVv+vMAfkSOJw=";
+  mvnHash = "sha256-bLGIq9wDfppYbzLT9U3E+IPTjzCiAPRCVsjBfsNvgD8=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 -t "$out" target/keycloak-discord-${version}.jar
+    install -Dm444 -t "$out" target/keycloak-discord-${finalAttrs.version}.jar
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/iForged/keycloak-discord";
+    changelog = "https://github.com/iForged/keycloak-discord/releases/tag/v${finalAttrs.version}";
     description = "Keycloak Identity Provider extension for Discord";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
@@ -32,4 +38,4 @@ maven.buildMavenPackage rec {
       anish
     ];
   };
-}
+})
