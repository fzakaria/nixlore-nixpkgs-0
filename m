From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] emacs: do not change the current env in update-from-overlay.py
Date: Tue, 03 Mar 2026 17:08:10 +0000
Message-ID: <496276.patch.3a6925fab079@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/3a6925fab079599ea1a7f7c036324208f7435719
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/update-from-overlay.py   | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index 8b98fb58bccc..f048d6cd42fc 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -199,12 +199,14 @@ def check_fileset(
             "-A",
             f"emacsPackages.{nix_attr}",
         ]
-        environment = os.environ
-        environment["NIXPKGS_ALLOW_BROKEN"] = "1"
+        env = os.environ.copy()
+        env["NIXPKGS_ALLOW_BROKEN"] = "1"
 
         logging.info(f"Testing {nix_attr}")
         # TODO: capture the output (to put it in the logfile).
-        result = subprocess.run(cmdline, capture_output=True, text=True, check=True)
+        result = subprocess.run(
+            cmdline, capture_output=True, text=True, check=True, env=env
+        )
         logging.debug(f"""
 Shell Command: {result.args}
 Output:
