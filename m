From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shared_desktop_ontologies: fix build with cmake4
Date: Fri, 24 Oct 2025 22:09:58 +0000
Message-ID: <455380.patch.baba65744b7b@nixpkgs.nixlore.dev>
In-Reply-To: <455380@nixpkgs.nixlore.dev>
References: <455380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455380/commits/baba65744b7b92d6351540b5423f9c8f05649588
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shared_desktop_ontologies/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sh/shared_desktop_ontologies/package.nix b/pkgs/by-name/sh/shared_desktop_ontologies/package.nix
index f5aea7495470..c3b84b610709 100644
--- a/pkgs/by-name/sh/shared_desktop_ontologies/package.nix
+++ b/pkgs/by-name/sh/shared_desktop_ontologies/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     homepage = "https://oscaf.sourceforge.net/";
     description = "Ontologies necessary for the Nepomuk semantic desktop";
