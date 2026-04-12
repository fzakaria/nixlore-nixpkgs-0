From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs.pkgs.p4-16-mode: remove unneeded override
Date: Sun, 12 Apr 2026 19:39:10 +0000
Message-ID: <509349.patch.9d10842ede7d@nixpkgs.nixlore.dev>
In-Reply-To: <509349@nixpkgs.nixlore.dev>
References: <509349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509349/commits/9d10842ede7d11dc1545467f9fcdd0381062f951
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not needed because we vendor fixes for Emacs bug#77143 and
bug#80744 in elpa2nix.el.
---
 .../elisp-packages/nongnu-common-overrides.nix   | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
index c8f2a54ad826..06c66787c3f1 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
@@ -20,21 +20,5 @@ in
       yasnippet
     ]
   );
-
-  p4-16-mode = super.p4-16-mode.overrideAttrs {
-    # workaround https://github.com/NixOS/nixpkgs/issues/301795
-    prePatch = ''
-      mkdir tmp-untar-dir
-      pushd tmp-untar-dir
-
-      tar --extract --verbose --file=$src
-      content_directory=$(echo p4-16-mode-*)
-      cp --verbose $content_directory/p4-16-mode-pkg.el $content_directory/p4-pkg.el
-      src=$PWD/$content_directory.tar
-      tar --create --verbose --file=$src $content_directory
-
-      popd
-    '';
-  };
   # keep-sorted end
 }
