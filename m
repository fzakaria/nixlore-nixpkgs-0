From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaviate: 1.35.2 -> 1.37.4; add nix-update-script
Date: Mon, 25 May 2026 09:12:01 +0000
Message-ID: <523926.patch.99c4da728284@nixpkgs.nixlore.dev>
In-Reply-To: <523926@nixpkgs.nixlore.dev>
References: <523926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523926/commits/99c4da728284bd23a64694a02482ae587b832ed9
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weaviate/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index 06c118287c79..5b041c7c98e4 100644
--- a/pkgs/by-name/we/weaviate/package.nix
+++ b/pkgs/by-name/we/weaviate/package.nix
@@ -2,20 +2,21 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "weaviate";
-  version = "1.35.2";
+  version = "1.37.4";
 
   src = fetchFromGitHub {
     owner = "weaviate";
     repo = "weaviate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FDDwC9CnnMhwI9iqEEGwklE7lr9vOOCYCJ8X389gw7U=";
+    hash = "sha256-mjjDya02L9q/pi7337v5CEnKpugIK2YJt3kRLtwQSmk=";
   };
 
-  vendorHash = "sha256-xcsVJ1H1S/cszR/t6cHUrW0Wtn/c/PV2RQ04qGdMmD0=";
+  vendorHash = "sha256-rxdln7k0VKFaEehrej4KOyqWugsrz63jdLxwD/ywGug=";
 
   subPackages = [ "cmd/weaviate-server" ];
 
@@ -29,6 +30,8 @@ buildGoModule (finalAttrs: {
     ln -s $out/bin/weaviate-server $out/bin/weaviate
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "ML-first vector search engine";
     homepage = "https://github.com/weaviate/weaviate";
