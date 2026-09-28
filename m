From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] emacs: re-compute package-directory-list after extending load-path
Date: Mon, 28 Sep 2026 02:03:10 +0000
Message-ID: <567720.patch.049760681863@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/049760681863a682da39236334e01b55d861a795
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, package-installed-p does not work for Emacs lisp packages
in Nix profiles.  This is tested in the upcoming NixOS test.
---
 pkgs/applications/editors/emacs/site-start.el | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
index ab193513d5d4..dea915528e6b 100644
--- a/pkgs/applications/editors/emacs/site-start.el
+++ b/pkgs/applications/editors/emacs/site-start.el
@@ -16,6 +16,10 @@ least specific (the system profile)"
     (when (file-exists-p default-directory)
       (setq load-path (cons default-directory load-path))
       (normal-top-level-add-subdirs-to-load-path))))
+;; The default/standard value of `package-directory-list' depends on `load-path'.
+;; So we re-compute `package-directory-list' after modifying `load-path'.
+;; See Emacs bug https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81982.
+(custom-reevaluate-setting 'package-directory-list)
 
 ;;; Set up native-comp load path.
 (when (featurep 'native-compile)
