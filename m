From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] emacs: lint update-from-overlay.py with ruff
Date: Tue, 03 Mar 2026 17:07:58 +0000
Message-ID: <496276.patch.de141ab7f06c@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/de141ab7f06cbbfe7aba59b3a6b0714fe20e51dc
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/update-from-overlay.py        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index cf8a9a47bf1e..3dc35bfa8583 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -1,6 +1,8 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i python3 -p nix git
 
+# linter: ruff check update-from-overlay.py
+
 import argparse
 import contextlib
 import dataclasses
@@ -15,8 +17,8 @@ import urllib.request
 
 @dataclasses.dataclass
 class EmacsOverlay:
-    git_url : str = f'https://github.com/nix-community/emacs-overlay'
-    raw_url : str = f'https://raw.githubusercontent.com/nix-community/emacs-overlay'
+    git_url : str = 'https://github.com/nix-community/emacs-overlay'
+    raw_url : str = 'https://raw.githubusercontent.com/nix-community/emacs-overlay'
     # The field declaration here is a hack around the error:
     # ValueError: mutable default <class 'dict'> for field elisp_packages_set is not allowed: use default_factory
     # See more at https://peps.python.org/pep-0557/#mutable-default-values
@@ -73,7 +75,7 @@ def main (emacs_overlay : EmacsOverlay,
 
     args = argument_parser.parse_args()
 
-    if args.commit == None:
+    if args.commit is None:
         sha = emacs_overlay.master_sha()
     else:
         sha = args.commit
@@ -217,7 +219,7 @@ def commit_fileset (name: str, sha: str, datestring : str | None,
     nix_attrs = emacs_overlay.elisp_packages_set[name]['nix_attrs']
     basename = emacs_overlay.elisp_packages_set[name]['basename']
 
-    if datestring == None:
+    if datestring is None:
         datestring = datetime.datetime.today().strftime('%Y-%m-%d')
         logger.debug(f'Date string not provided, using {datestring}')
     else:
