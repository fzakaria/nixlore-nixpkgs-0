From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] emacs: simplify datastring type in update-from-overlay.py
Date: Tue, 03 Mar 2026 17:08:05 +0000
Message-ID: <496276.patch.ebca3d1d204f@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/ebca3d1d204f3ab45defb6287f21b5bc0dffd0dc
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's impossible that datastring is None.
---
 .../emacs/elisp-packages/update-from-overlay.py        | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index cde191f5f05c..51cbae024b9a 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -238,7 +238,7 @@ Output:
 def commit_fileset(
     name: str,
     sha: str,
-    datestring: str | None,
+    datestring: str,
     emacs_overlay: EmacsOverlay,
     here_directory: HereDirectory,
     logger: logging.Logger,
@@ -248,18 +248,14 @@ def commit_fileset(
     Arguments:
     name -- The name of fileset.
     sha -- The commit SHA of emacs-overlay from which the files are retrieved.
-    datestring -- The date to be written on commit message. If None, use the current time.
+    datestring -- The date to be written on commit message.
     """
     logger.debug("BEGIN")
 
     nix_attrs = emacs_overlay.elisp_packages_set[name]["nix_attrs"]
     basename = emacs_overlay.elisp_packages_set[name]["basename"]
 
-    if datestring is None:
-        datestring = datetime.datetime.today().strftime("%Y-%m-%d")
-        logger.debug(f"Date string not provided, using {datestring}")
-    else:
-        logger.debug(f"Date string was provided: {datestring}")
+    logging.debug(f"Date: {datestring}")
 
     cmdline_verify = ["git", "diff", "--exit-code", "--quiet", "--", basename]
     result_verify = subprocess.run(cmdline_verify)
