From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] emacs: simplify git diff command in update-from-overlay.py
Date: Tue, 03 Mar 2026 17:08:06 +0000
Message-ID: <496276.patch.e7262b14bde4@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/e7262b14bde43f41b5a69d9ddf28fb36e4a49444
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--quiet implies --exit-code.
---
 .../editors/emacs/elisp-packages/update-from-overlay.py         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index 51cbae024b9a..86db48a60b65 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -257,7 +257,7 @@ def commit_fileset(
 
     logging.debug(f"Date: {datestring}")
 
-    cmdline_verify = ["git", "diff", "--exit-code", "--quiet", "--", basename]
+    cmdline_verify = ["git", "diff", "--quiet", "--", basename]
     result_verify = subprocess.run(cmdline_verify)
 
     if result_verify.returncode != 0:
