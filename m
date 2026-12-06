From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] librdf_redland: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:59 +0000
Message-ID: <598343.patch.91d03e1921cf@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/91d03e1921cf61df78e97a75c8d87d6298dd5b40
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librdf_redland/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/librdf_redland/package.nix b/pkgs/by-name/li/librdf_redland/package.nix
index a324139eb3f5..8f302fe29f4b 100644
--- a/pkgs/by-name/li/librdf_redland/package.nix
+++ b/pkgs/by-name/li/librdf_redland/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-3hhH97WQIcFr3HKrtNji2Rh81hJNaRVvMybdNO4ENoE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     pkg-config
@@ -64,6 +67,11 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # fails 1 out of 17 tests with a segmentation fault
 
+  # redland-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/redland-config
+  '';
+
   meta = {
     description = "C libraries that provide support for the Resource Description Framework (RDF)";
     homepage = "https://librdf.org/";
