From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] emacs: allow running update-from-overlay.py anywhere in Nixpkgs
Date: Tue, 03 Mar 2026 17:08:02 +0000
Message-ID: <496276.patch.b8448e0686d5@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/b8448e0686d5d073a3a4069648a0704e985f3a45
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/update-from-overlay.py         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index 36a20c50a49b..c57ed0fde639 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -64,7 +64,7 @@ class EmacsOverlay:
 
 @dataclasses.dataclass
 class HereDirectory:
-    path: pathlib.Path = pathlib.Path(".").resolve()
+    path: pathlib.Path = pathlib.Path(__file__).resolve().parent
 
     def git_root(self) -> pathlib.Path:
         """Returns the root directory of Git repository."""
