From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] emacs: do not add /run/current-system/sw/bin to tramp-remote-path
Date: Mon, 28 Sep 2026 02:03:09 +0000
Message-ID: <567720.patch.3e486d119150@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/3e486d119150f3e00d6c8a2bfb0c989a0d02882a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default value of tramp-remote-path contains
tramp-default-remote-path which contains /run/current-system/sw/bin.
---
 pkgs/applications/editors/emacs/site-start.el | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
index 4fcaf182cca5..ab193513d5d4 100644
--- a/pkgs/applications/editors/emacs/site-start.el
+++ b/pkgs/applications/editors/emacs/site-start.el
@@ -54,9 +54,7 @@ least specific (the system profile)"
   ;; TODO: We should also add the other `NIX_PROFILES' to this path.
   ;; However, these are user-specific, so we would need to discover
   ;; them dynamically after connecting via `tramp'
-  '(progn
-     (add-to-list 'tramp-remote-path "/run/current-system/sw/bin")
-     (add-to-list 'tramp-remote-path "/run/wrappers/bin")))
+  '(add-to-list 'tramp-remote-path "/run/wrappers/bin"))
 
 ;;; C source directory
 ;;;
