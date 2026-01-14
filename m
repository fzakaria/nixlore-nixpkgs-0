From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polymake: enable polydb
Date: Wed, 14 Jan 2026 12:23:33 +0000
Message-ID: <480023.patch.977d6545b9fa@nixpkgs.nixlore.dev>
In-Reply-To: <480023@nixpkgs.nixlore.dev>
References: <480023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480023/commits/977d6545b9fa035499fac7ffac393d9d54a59876
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polymake/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/polymake/package.nix b/pkgs/by-name/po/polymake/package.nix
index 8c674f3e76cc..14bab383ce24 100644
--- a/pkgs/by-name/po/polymake/package.nix
+++ b/pkgs/by-name/po/polymake/package.nix
@@ -15,6 +15,7 @@
   ninja,
   ant,
   openjdk,
+  mongoc,
   perl,
   perlPackages,
   makeWrapper,
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
     lrs
     nauty
     openjdk
+    mongoc
   ]
   ++ (with perlPackages; [
     JSON
@@ -63,6 +65,10 @@ stdenv.mkDerivation rec {
     XMLSAX
   ]);
 
+  configureFlags = [
+    "--with-mongoc=${mongoc}"
+  ];
+
   ninjaFlags = [
     "-C"
     "build/Opt"
