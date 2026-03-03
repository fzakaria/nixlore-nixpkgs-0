From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] emacs: simplify path operation in update-from-overlay.py
Date: Tue, 03 Mar 2026 17:08:03 +0000
Message-ID: <496276.patch.64f3c34d7c2c@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/64f3c34d7c2c1ee336a86b9aab51986daa9c70bc
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/update-from-overlay.py         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index c57ed0fde639..5805a755ba74 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -190,7 +190,7 @@ def fetch_fileset(
     basename = emacs_overlay.elisp_packages_set[name]["basename"]
     url = f"{emacs_overlay.raw_url}/{sha}/{location}/{basename}"
 
-    destination = pathlib.Path(here_directory.path, basename).resolve()
+    destination = here_directory.path / basename
 
     logger.debug(f"Getting {url}")
 
