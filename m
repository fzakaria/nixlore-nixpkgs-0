From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] emacs: exit update-from-overlay.py if subprocess fails to run
Date: Tue, 03 Mar 2026 17:08:01 +0000
Message-ID: <496276.patch.16a6f4613156@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/16a6f461315634a7de8a3aaa90fbb786293e5cbc
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/update-from-overlay.py        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index 8719a66d5950..36a20c50a49b 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -58,7 +58,7 @@ class EmacsOverlay:
     def master_sha(self) -> str:
         """Return the SHA of current master tip."""
         cmdline = ["git", "ls-remote", "--branches", self.git_url, "refs/heads/master"]
-        result = subprocess.run(cmdline, capture_output=True, text=True)
+        result = subprocess.run(cmdline, capture_output=True, text=True, check=True)
         return result.stdout.split()[0]
 
 
@@ -69,7 +69,7 @@ class HereDirectory:
     def git_root(self) -> pathlib.Path:
         """Returns the root directory of Git repository."""
         cmdline = ["git", "rev-parse", "--show-toplevel"]
-        result = subprocess.run(cmdline, capture_output=True, text=True)
+        result = subprocess.run(cmdline, capture_output=True, text=True, check=True)
 
         return pathlib.Path(result.stdout.rstrip()).resolve()
 
@@ -230,7 +230,7 @@ def check_fileset(
 
         logger.info(f"Testing {nix_attr}")
         # TODO: capture the output (to put it in the logfile).
-        result = subprocess.run(cmdline, capture_output=True, text=True)
+        result = subprocess.run(cmdline, capture_output=True, text=True, check=True)
         logger.debug(f"""
 Shell Command: {result.args}
 Output:
@@ -275,7 +275,9 @@ def commit_fileset(
 emacs-overlay commit: {sha}
 """
         cmdline_commit = ["git", "commit", "--message", commit_message, "--", basename]
-        result_commit = subprocess.run(cmdline_commit, capture_output=True, text=True)
+        result_commit = subprocess.run(
+            cmdline_commit, capture_output=True, text=True, check=True
+        )
         logger.info(f"File {basename} committed")
         logger.debug(f"""
 Shell Command: {result_commit.args}
