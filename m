From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] librdf_rasqal: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:13:00 +0000
Message-ID: <598343.patch.5b2fc22a7b0a@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/5b2fc22a7b0af08cab4bc41457ba93c8f7da8c97
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librdf_rasqal/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/librdf_rasqal/package.nix b/pkgs/by-name/li/librdf_rasqal/package.nix
index 10cc77247af2..8fd6c3e3f900 100644
--- a/pkgs/by-name/li/librdf_rasqal/package.nix
+++ b/pkgs/by-name/li/librdf_rasqal/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-aSTJrGVwvSQalmn4O0Z8cooyJHC/NPSy2k9pSSzP2Xw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -40,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  # rasqal-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/rasqal-config
+  '';
+
   meta = {
     description = "Library that handles Resource Description Framework (RDF)";
     homepage = "https://librdf.org/rasqal";
