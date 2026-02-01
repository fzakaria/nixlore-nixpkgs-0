From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] keycloak.plugins.scim-keycloak-user-storage-spi: unstable-2024-02-14 -> kc25_0_4
Date: Sun, 01 Feb 2026 20:32:59 +0000
Message-ID: <486021.patch.1a6fdd8b7d54@nixpkgs.nixlore.dev>
In-Reply-To: <486021@nixpkgs.nixlore.dev>
References: <486021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486021/commits/1a6fdd8b7d54e83437511652fce1dcfe853418bd
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56ea2b2f9628cb8c143097df94e4c8035b8bebb3)
---
 .../scim-keycloak-user-storage-spi/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
index cb979db32959..3be683858f69 100644
--- a/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
+++ b/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
@@ -3,19 +3,18 @@
   fetchFromGitHub,
   maven,
 }:
-
-maven.buildMavenPackage {
+maven.buildMavenPackage rec {
   pname = "scim-keycloak-user-storage-spi";
-  version = "unstable-2024-02-14";
+  version = "kc25_0_4";
 
   src = fetchFromGitHub {
     owner = "justin-stephenson";
     repo = "scim-keycloak-user-storage-spi";
-    rev = "6c59915836d9a559983326bbb87f895324bb75e4";
-    hash = "sha256-BSso9lU542Aroxu0RIX6NARc10lGZ04A/WIWOVtdxHw=";
+    rev = version;
+    hash = "sha256-xEnYblL5lxs1pebxGy4pXiZrMJT0KwIZqB4dztRyz/A=";
   };
 
-  mvnHash = "sha256-xbGlVZl3YtbF372kCDh+UdK5pLe6C6WnGgbEXahlyLw=";
+  mvnHash = "sha256-UUJXHQRqshaMpr4g8m2hdBy/dpl/IImkY+KGnUF1jAs=";
 
   installPhase = ''
     install -D "target/scim-user-spi-0.0.1-SNAPSHOT.jar" "$out/scim-user-spi-0.0.1-SNAPSHOT.jar"
@@ -23,11 +22,14 @@ maven.buildMavenPackage {
 
   meta = {
     homepage = "https://github.com/justin-stephenson/scim-keycloak-user-storage-spi";
-    description = "Third party module that extends Keycloak, allow for user storage in an external scimv2 server";
+    description = "Keycloak module that allows for user storage in an external SCIM 2.0 server";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
     ];
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ s1341 ];
+    maintainers = with lib.maintainers; [
+      s1341
+      anish
+    ];
   };
 }
