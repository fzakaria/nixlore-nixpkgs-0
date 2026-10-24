From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bonmin: move documentation to a separate output
Date: Sat, 24 Oct 2026 10:13:49 +0000
Message-ID: <578258.patch.706ebd5ece3a@nixpkgs.nixlore.dev>
In-Reply-To: <578258@nixpkgs.nixlore.dev>
References: <578258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578258/commits/706ebd5ece3a3e6a8cd00fd6ff5a12a6a010c2ab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The doxygen formula logs referenced texlive, which leaked it into the
runtime closure of bonmin and casadi.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bo/bonmin/package.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bonmin/package.nix b/pkgs/by-name/bo/bonmin/package.nix
index a710c5fd7dc6..3b874e46eb32 100644
--- a/pkgs/by-name/bo/bonmin/package.nix
+++ b/pkgs/by-name/bo/bonmin/package.nix
@@ -32,7 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-nqjAQ1NdNJ/T4p8YljEWRt/uy2aDwyBeAsag0TmRc5Q=";
   };
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+  # The old autoconf-generated configure script does not support `--docdir`
+  setOutputFlags = false;
+
   __structuredAttrs = true;
+  strictDeps = true;
 
   nativeBuildInputs = [
     doxygen
@@ -77,8 +85,17 @@ stdenv.mkDerivation (finalAttrs: {
       ""
   '';
 
-  # install documentation
-  postInstall = "make install-doxygen-docs";
+  # Install the doxygen documentation into the separate `doc` output
+  installTargets = [
+    "install"
+    "install-doxygen-docs"
+  ];
+  installFlags = [ "DocInstallDir=${placeholder "doc"}/share/doc/bonmin" ];
+
+  # The LaTeX logs from the formula rendering reference texlive
+  postInstall = ''
+    rm -f $doc/share/doc/bonmin/doxydoc/_formulas*.log
+  '';
 
   meta = {
     description = "Open-source code for solving general MINLP (Mixed Integer NonLinear Programming) problems";
