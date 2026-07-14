From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] keycloak.plugins.keycloak-orgs: 0.126 -> 0.168
Date: Tue, 14 Jul 2026 09:38:44 +0000
Message-ID: <541744.patch.838e2790ae56@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744/commits/838e2790ae5642ce296a87080b0c61e12a6b5db0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../ke/keycloak/keycloak-orgs/default.nix     | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
index ec8c0962bc64..486048510d9a 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
@@ -2,33 +2,40 @@
   maven,
   lib,
   fetchFromGitHub,
+  nix-update-script,
 }:
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-orgs";
-  version = "0.126";
+  version = "0.168";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-orgs";
-    tag = "v${version}";
-    hash = "sha256-AQvIkmm8YJoNMcN+85OEbBud7YDLAlk5NfC05js1k2Y=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hTmMPtj21IP1tidGgrCjBvYnezjW9UsSMwjxX8UMY1g=";
   };
 
-  mvnHash = "sha256-lq3N0XBRyR9I6U0gvjsjJ9r6fZINSsTWAMvdDEIsT0g=";
+  mvnHash = "sha256-NeL9U2MdCmHiYHOArJeY3oq9Qh0Yrx3N6+ZV3y7n9Ms=";
 
-  # Tell buildnumber-maven-plugin to use a fallback value because git/.git aren't present
-  mvnParameters = "-Dmaven.buildNumber.revisionOnScmFailure=v${version} -DskipTests";
+  # no .git present, so give buildnumber a fallback and skip the spotless check
+  mvnParameters = "-Dmaven.buildNumber.revisionOnScmFailure=v${finalAttrs.version} -DskipTests -Dspotless.check.skip=true";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   installPhase = ''
     runHook preInstall
-    install -Dm644 -t "$out" target/keycloak-orgs-${version}.jar
+    install -Dm644 -t "$out" target/keycloak-orgs-${finalAttrs.version}.jar
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/p2-inc/keycloak-orgs";
+    changelog = "https://github.com/p2-inc/keycloak-orgs/releases/tag/v${finalAttrs.version}";
     description = "Multi-tenancy on a single Keycloak realm via first-class organization objects";
     license = lib.licenses.elastic20;
     maintainers = with lib.maintainers; [ anish ];
   };
-}
+})
