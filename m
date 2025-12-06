From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] emacsPackages.manualPackages.notdeft: 0-unstable-2025-02-04 -> 0-unstable-2025-06-14
Date: Sat, 06 Dec 2025 11:27:57 +0000
Message-ID: <468382.patch.1fe23b03ce4a@nixpkgs.nixlore.dev>
In-Reply-To: <468382@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382/commits/1fe23b03ce4a8e1e016cfada58bb105383abdf26
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../notdeft/notdeft-xapian-program.diff       | 23 +++++++++++++++++++
 .../manual-packages/notdeft/package.nix       | 12 ++++++----
 2 files changed, 30 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/notdeft-xapian-program.diff

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/notdeft-xapian-program.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/notdeft-xapian-program.diff
new file mode 100644
index 000000000000..a7e607ef7e0d
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/notdeft-xapian-program.diff
@@ -0,0 +1,23 @@
+diff --git a/notdeft-xapian.el b/notdeft-xapian.el
+index e71ef3e..5fad501 100644
+--- a/notdeft-xapian.el
++++ b/notdeft-xapian.el
+@@ -13,17 +13,7 @@
+ 
+ ;;; Code:
+ 
+-(defcustom notdeft-xapian-program
+-  (let ((dir (expand-file-name
+-              "xapian"
+-               (file-name-directory
+-	        (locate-library "notdeft-xapian.el")))))
+-    (when (and dir (file-directory-p dir))
+-      (cl-some (lambda (cand)
+-                 (let ((exe (expand-file-name cand dir)))
+-                   (when (file-executable-p exe)
+-                     exe)))
+-               '("notdeft-xapian" "notdeft-xapian.exe"))))
++(defcustom notdeft-xapian-program "@notdeft-xapian@"
+   "Xapian backend's executable program path.
+ Specified as an absolute path. Must be set appropriately for the
+ `notdeft-xapian' feature to be usable, on which much of NotDeft
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
index ed350c016d4b..d04c58ad42f0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
@@ -18,21 +18,23 @@
 
 melpaBuild {
   pname = "notdeft";
-  version = "0-unstable-2025-02-04";
+  version = "0-unstable-2025-06-14";
 
   src = fetchFromGitHub {
     owner = "hasu";
     repo = "notdeft";
-    rev = "de2b6a7666e9e5010184966f89a04241f221afe3";
-    hash = "sha256-B8aVRb8hyAKmHTTVCtDRcb2F0Rs5zhlqyfRe7IxH5jc=";
+    rev = "e0426807f608f550df14b7cd50b8455dee4dbfb3";
+    hash = "sha256-RB7KL04JNJ0d+wH9Q7aHCLYJHevy67XfXEyDxpjTbvg=";
   };
 
   packageRequires = lib.optional withHydra hydra ++ lib.optional withIvy ivy;
 
+  patches = [
+    ./notdeft-xapian-program.diff
+  ];
   postPatch = ''
     substituteInPlace notdeft-xapian.el \
-      --replace-fail 'defcustom notdeft-xapian-program nil' \
-                     "defcustom notdeft-xapian-program \"$out/bin/notdeft-xapian\""
+      --replace-fail "@notdeft-xapian@" "$out/bin/notdeft-xapian"
   '';
 
   files = ''
