From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chartdb: fix superfluous use of pname
Date: Tue, 23 Dec 2025 01:39:21 +0000
Message-ID: <473469.patch.294c40f3415e@nixpkgs.nixlore.dev>
In-Reply-To: <473469@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469/commits/294c40f3415e498560413c25463183897594c122
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chartdb/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
index da6ad2ad4f1d..10fef9d1428d 100644
--- a/pkgs/by-name/ch/chartdb/package.nix
+++ b/pkgs/by-name/ch/chartdb/package.nix
@@ -5,16 +5,15 @@
   nodejs_24,
 }:
 let
-  name = "chartdb";
   version = "1.19.0"; # https://github.com/chartdb/chartdb/releases
 in
 buildNpmPackage {
-  pname = name;
+  pname = "chartdb";
   inherit version;
 
   src = fetchFromGitHub {
-    owner = name;
-    repo = name;
+    owner = "chartdb";
+    repo = "chartdb";
     rev = "v${version}";
     hash = "sha256-vRnxvX86K0Nm+h/jWN1YRJXknYsq3nBhpxRA12m9kfU=";
   };
@@ -30,8 +29,8 @@ buildNpmPackage {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/${name}
-    cp -r dist/* $out/share/${name}
+    mkdir -p $out/share/chartdb
+    cp -r dist/* $out/share/chartdb
 
     runHook postInstall
   '';
@@ -39,7 +38,7 @@ buildNpmPackage {
   meta = {
     description = "Open-source database diagrams editor";
     longDescription = "Database diagrams editor that allows you to visualize and design your DB with a single query";
-    homepage = "https://${name}.io/";
+    homepage = "https://chartdb.io/";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       malix
