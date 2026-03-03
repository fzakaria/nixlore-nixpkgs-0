From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] emacs: type-check update-from-overlay.py with mypy
Date: Tue, 03 Mar 2026 17:08:00 +0000
Message-ID: <496276.patch.ae4c428a2f55@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/ae4c428a2f5500e2204788d81d8102449edc3ce9
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/update-from-overlay.py        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index e4860da7c683..8719a66d5950 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -3,6 +3,7 @@
 
 # linter: ruff check update-from-overlay.py
 # formatter: ruff format update-from-overlay.py
+# type-checker: mypy update-from-overlay.py
 
 import argparse
 import contextlib
@@ -220,7 +221,7 @@ def check_fileset(
         cmdline = [
             "nix-instantiate",
             "--show-trace",
-            here_directory.git_root(),
+            str(here_directory.git_root()),
             "-A",
             f"emacsPackages.{nix_attr}",
         ]
