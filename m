From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] emacs: use smaller func param git_root in update-from-overlay.py
Date: Tue, 03 Mar 2026 17:08:12 +0000
Message-ID: <496276.patch.555ae74a84d3@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/555ae74a84d3dc866b6e3199c4c275bc40a3ddf7
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/update-from-overlay.py        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index 224a4c2ef40e..79824c322620 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -75,7 +75,7 @@ class HereDirectory:
 
 def main(
     emacs_overlay: EmacsOverlay,
-    here_directory: HereDirectory,
+    git_root: pathlib.Path,
     argument_parser: argparse.ArgumentParser,
 ) -> None:
     """The entry point."""
@@ -117,7 +117,7 @@ def main(
         check_fileset(
             name,
             emacs_overlay=emacs_overlay,
-            here_directory=here_directory,
+            git_root=git_root,
         )
 
     for name in emacs_overlay.elisp_packages_set:
@@ -181,7 +181,7 @@ def fetch_fileset(
 def check_fileset(
     name: str,
     emacs_overlay: EmacsOverlay,
-    here_directory: HereDirectory,
+    git_root: pathlib.Path,
 ) -> None:
     """Smoke-test the fileset.
 
@@ -194,7 +194,7 @@ def check_fileset(
         cmdline = [
             "nix-instantiate",
             "--show-trace",
-            str(here_directory.git_root()),
+            str(git_root),
             "-A",
             f"emacsPackages.{nix_attr}",
         ]
@@ -264,6 +264,6 @@ if __name__ == "__main__":
     with contextlib.chdir(here_directory.path):
         main(
             emacs_overlay=emacs_overlay,
-            here_directory=here_directory,
+            git_root=here_directory.git_root(),
             argument_parser=argument_parser,
         )
