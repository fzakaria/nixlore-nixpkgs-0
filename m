From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2: 2.3.232 -> 2.4.240
Date: Fri, 03 Oct 2025 19:46:48 +0000
Message-ID: <448316.patch.049d10855759@nixpkgs.nixlore.dev>
In-Reply-To: <448316@nixpkgs.nixlore.dev>
References: <448316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448316/commits/049d10855759c3e6032b3871435615194ef9b65d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/h2database/h2database/releases/tag/version-2.4.240
---
 pkgs/by-name/h2/h2/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2/package.nix b/pkgs/by-name/h2/h2/package.nix
index d060e2465b79..bd076f31073f 100644
--- a/pkgs/by-name/h2/h2/package.nix
+++ b/pkgs/by-name/h2/h2/package.nix
@@ -9,7 +9,7 @@
 
 maven.buildMavenPackage rec {
   pname = "h2";
-  version = "2.3.232";
+  version = "2.4.240";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
     owner = "h2database";
     repo = "h2database";
     tag = "version-${version}";
-    hash = "sha256-voqQ4JqYkHRxVdxMGsHmKirQXMP7s44rTXeasWWW2Jw=";
+    hash = "sha256-Cy6MoumJBhhcYT6dCHWeOfmhjGRkdNvSONdIiZaf6uU=";
   };
 
   mvnParameters = "-f h2/pom.xml";
@@ -52,7 +52,10 @@ maven.buildMavenPackage rec {
     description = "Java SQL database";
     homepage = "https://h2database.com/html/main.html";
     changelog = "https://h2database.com/html/changelog.html";
-    license = lib.licenses.mpl20;
+    license = with lib.licenses; [
+      epl10
+      mpl20
+    ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       mahe
