From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.notdeft: fix license, remove unused arg
Date: Sun, 04 Oct 2026 10:07:37 +0000
Message-ID: <570112.patch.2e5e4789e211@nixpkgs.nixlore.dev>
In-Reply-To: <570112@nixpkgs.nixlore.dev>
References: <570112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570112/commits/2e5e4789e2119cb5b7f52a4fc08b6dca5331df31
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../elisp-packages/manual-packages/notdeft/package.nix   | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
index d04c58ad42f0..aca2f620155b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   melpaBuild,
   fetchFromGitHub,
   hydra,
@@ -67,7 +66,13 @@ melpaBuild {
     homepage = "https://tero.hasu.is/notdeft/";
     description = "Fork of Deft that uses Xapian as a search engine";
     maintainers = [ lib.maintainers.nessdoor ];
-    license = lib.licenses.bsd3;
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Plus
+        bsd3
+        gpl2Plus
+      ];
     platforms = lib.platforms.linux;
   };
 }
