From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-macport: backport tramp-get-connection-local-criteria
Date: Sat, 17 Oct 2026 22:34:57 +0000
Message-ID: <575428.patch.e9cb6c964f24@nixpkgs.nixlore.dev>
In-Reply-To: <575428@nixpkgs.nixlore.dev>
References: <575428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575428/commits/e9cb6c964f24bdb8248212d1afc421dca021de93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function is used in the CVE-2024-53920.patch.

(cherry picked from commit fb6bfbf3b1690e901bbb2c0e375c59588b9ebc4d)
---
 ...amp-get-connection-local-criteria-30.patch | 32 +++++++++++++++++++
 pkgs/applications/editors/emacs/sources.nix   |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/backport-tramp-get-connection-local-criteria-30.patch

diff --git a/pkgs/applications/editors/emacs/backport-tramp-get-connection-local-criteria-30.patch b/pkgs/applications/editors/emacs/backport-tramp-get-connection-local-criteria-30.patch
new file mode 100644
index 000000000000..1ec55b6bc268
--- /dev/null
+++ b/pkgs/applications/editors/emacs/backport-tramp-get-connection-local-criteria-30.patch
@@ -0,0 +1,32 @@
+A CVE-2026-108976 fix[1] was backported to emacs30[2] and
+emacs30-macport[3].  Those backports are incomplete because the fix
+uses a new function tramp-get-connection-local-criteria which is not
+available in Emacs 30.  So in this patch we backport that new function
+tramp-get-connection-local-criteria from Emacs 31 to Emacs 30.
+
+Fixes: https://github.com/NixOS/nixpkgs/issues/575236
+
+[1]: https://cgit.git.savannah.gnu.org/cgit/emacs.git/commit/?h=emacs-31&id=044b0203267db3b7912325d076d79a79000afe75
+[2]: https://github.com/NixOS/nixpkgs/pull/573455
+[3]: https://github.com/NixOS/nixpkgs/pull/573469
+
+--- a/lisp/net/tramp.el
++++ b/lisp/net/tramp.el
+@@ -1608,6 +1608,17 @@ If nil, return `tramp-default-port'."
+   (or (tramp-file-name-port vec)
+       (tramp-get-method-parameter vec 'tramp-default-port)))
+ 
++(defsubst tramp-get-connection-local-criteria (vec)
++  "Get connection-local criteria for VEC."
++  (append
++   '(:application tramp)
++   (and-let* ((method (tramp-file-name-method vec)))
++     `(:protocol ,(substring-no-properties method)))
++   (and-let* ((user-domain (tramp-file-name-user-domain vec)))
++     `(:user ,(substring-no-properties user-domain)))
++   (and-let* ((host-port (tramp-file-name-host-port vec)))
++     `(:machine ,(substring-no-properties host-port)))))
++
+ ;;;###tramp-autoload
+ (defun tramp-file-name-unify (vec &optional localname)
+   "Unify VEC by removing localname and hop from `tramp-file-name' structure.
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 5cd68f6ad0c0..2fdcd4c8d5a1 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -204,6 +204,10 @@ in
           "lisp/net/tramp.el"
         ];
       })
+      (builtins.path {
+        name = "backport-tramp-get-connection-local-criteria-30.patch";
+        path = ./backport-tramp-get-connection-local-criteria-30.patch;
+      })
     ];
   });
 }
