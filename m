From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swim: 0.17.0 -> 0.18.0
Date: Wed, 06 May 2026 01:35:31 +0000
Message-ID: <517100.patch.6f5cd1ec38dc@nixpkgs.nixlore.dev>
In-Reply-To: <517100@nixpkgs.nixlore.dev>
References: <517100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517100/commits/6f5cd1ec38dcf356d61835edb7dcc51b66a65564
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/spade-lang/swim/-/compare/v0.17.0...v0.18.0

Changelog: https://gitlab.com/spade-lang/swim/-/blob/v0.18.0/CHANGELOG.md
---
 pkgs/by-name/sw/swim/package.nix | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sw/swim/package.nix b/pkgs/by-name/sw/swim/package.nix
index 821678b28616..5c5528bc7759 100644
--- a/pkgs/by-name/sw/swim/package.nix
+++ b/pkgs/by-name/sw/swim/package.nix
@@ -10,25 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "swim";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitLab {
     owner = "spade-lang";
     repo = "swim";
     rev = "v${version}";
-    hash = "sha256-5GxOW5Np5CS1hO8Bd/CoKuRHMiQ9Q2Xz61NGyXXNF7Q=";
+    hash = "sha256-l0iEzctt3WHW7m3wnr5WdthqBlGSh0SxHCQlM6it0Ds=";
   };
 
-  cargoHash = "sha256-TmPw/vP4/LZrBOv1/vJBv3NIn75NnRQmtS4gdmZRH2w=";
-
-  preConfigure = ''
-    # de-vendor spade git submodule
-    test "$version" = "${spade.version}" || {
-      >&2 echo ERROR: version mismatch between spade and swim!
-      false
-    }
-    ln -s ${spade.src} runt/spade
-  '';
+  cargoHash = "sha256-k3sWg/oG5+ckxa10Jt/AncbyoB8kaOcG3xKPg1fl/ME=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -36,11 +27,15 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-  nativeCheckInputs = [ git ];
+  nativeCheckInputs = [
+    git
+    spade
+  ];
 
   checkFlags = [
-    # tries to clone https://gitlab.com/spade-lang/swim-templates
+    # tries to find git after clearing environ
     "--skip=init::tests::git_init_then_swim_init_works"
+    # tries to clone https://gitlab.com/spade-lang/swim-templates
     "--skip=init::tests::init_board_correctly_sets_project_name"
     "--skip=init::tests::init_board_creates_required_files"
     "--skip=plugin::test::deny_changes_to_plugins::edits_are_denied"
