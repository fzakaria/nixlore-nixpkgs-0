From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eilmeldung: use system aws-lc and sqlite
Date: Mon, 09 Nov 2026 14:06:18 +0000
Message-ID: <585485.patch.d11e23965432@nixpkgs.nixlore.dev>
In-Reply-To: <585485@nixpkgs.nixlore.dev>
References: <585485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585485/commits/d11e23965432d335f5193fae16f18b7a7dd912b9
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eilmeldung/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
index fdab704d2f0e..e91adfca64b2 100644
--- a/pkgs/by-name/ei/eilmeldung/package.nix
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -1,4 +1,7 @@
 {
+  aws-lc,
+  sqlite,
+  pkg-config,
   lib,
   rustPlatform,
   fetchFromGitHub,
@@ -21,7 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-FolTX7CBaHjJ5MjuoPydXdlPUIvkQldIzcW78CDJIaQ=";
 
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
+
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.bindgenHook
   ];
 
