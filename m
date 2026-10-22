From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gscan2pdf: enable strictDeps
Date: Thu, 22 Oct 2026 10:01:52 +0000
Message-ID: <577266.patch.05f407dd8c5d@nixpkgs.nixlore.dev>
In-Reply-To: <577266@nixpkgs.nixlore.dev>
References: <577266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577266/commits/05f407dd8c5d59d0551b5f8a1022c3715acc6d5d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gscan2pdf/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gs/gscan2pdf/package.nix b/pkgs/by-name/gs/gscan2pdf/package.nix
index a2097549a08b..fbad41a82cf3 100644
--- a/pkgs/by-name/gs/gscan2pdf/package.nix
+++ b/pkgs/by-name/gs/gscan2pdf/package.nix
@@ -74,6 +74,8 @@ perlPackages.buildPerlPackage rec {
     SubOverride
   ]);
 
+  strictDeps = true;
+
   # Required for the program to properly load its SVG assets
   postPatch = ''
     substituteInPlace bin/gscan2pdf \
@@ -105,6 +107,10 @@ perlPackages.buildPerlPackage rec {
     "man"
   ];
 
+  checkInputs = with perlPackages; [
+    GooCanvas2
+  ];
+
   nativeCheckInputs = [
     imagemagick
     libtiff
@@ -114,11 +120,13 @@ perlPackages.buildPerlPackage rec {
     unpaper
     pdftk
 
+    sane-backends
     xvfb-run
     file
     tesseract
   ]
   ++ (with perlPackages; [
+    Gtk3
     TestPod
   ]);
 
