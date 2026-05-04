From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcs2l: add shell completion + mainProgram
Date: Mon, 04 May 2026 17:09:50 +0000
Message-ID: <516577.patch.68fb2d745359@nixpkgs.nixlore.dev>
In-Reply-To: <516577@nixpkgs.nixlore.dev>
References: <516577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516577/commits/68fb2d7453590cddbc35413acaadc9c23ccc3dc3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcs2l/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/vc/vcs2l/package.nix b/pkgs/by-name/vc/vcs2l/package.nix
index 745bb39ac07f..06158152bc62 100644
--- a/pkgs/by-name/vc/vcs2l/package.nix
+++ b/pkgs/by-name/vc/vcs2l/package.nix
@@ -5,6 +5,7 @@
   git,
   breezy,
   subversion,
+  installShellFiles,
 }:
 
 with python3Packages;
@@ -26,6 +27,8 @@ buildPythonApplication (finalAttrs: {
     setuptools # pkg_resources is imported during runtime
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   makeWrapperArgs = [
     "--prefix"
     "PATH"
@@ -41,6 +44,11 @@ buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "vcs2l" ];
 
+  postInstall = ''
+    installShellCompletion $out/share/vcs2l-completion/vcs.{bash,fish,zsh}
+    rm -rf $out/share/vcs2l-completion
+  '';
+
   meta = {
     description = "Provides a command line tool to invoke vcs commands on multiple repositories";
     homepage = "https://github.com/ros-infrastructure/vcs2l";
@@ -49,5 +57,6 @@ buildPythonApplication (finalAttrs: {
       esteve
       sivteck
     ];
+    mainProgram = "vcs";
   };
 })
