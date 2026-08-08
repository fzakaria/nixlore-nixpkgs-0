From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl.pkgs.cffi-c2ffi: init as override of cffi
Date: Sat, 08 Aug 2026 00:53:07 +0000
Message-ID: <550354.patch.6f1d5815de4e@nixpkgs.nixlore.dev>
In-Reply-To: <550354@nixpkgs.nixlore.dev>
References: <550354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550354/commits/6f1d5815de4eb6134eb7bd718c6d2dc8573f7c8e
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make it a separate package to auto-reference c2ffi when needed, but not by default as c2ffi is heavy
---
 pkgs/development/lisp-modules/packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 416fb261fd12..f91f0ad86a4f 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -625,6 +625,21 @@ let
         };
       });
 
+      cffi-c2ffi = self.cffi.overrideLispAttrs (old: {
+        systems = old.systems ++ [
+          "cffi/c2ffi"
+          "cffi/c2ffi-generator"
+        ];
+        lispLibs = old.lispLibs ++ [
+          self.cl-ppcre
+          self.cl-json
+        ];
+        postPatch = (old.postPatch or "") + ''
+          echo '(unless (ignore-errors (c2ffi-executable-available?))
+              (setf *c2ffi-executable* "${pkgs.lib.getExe pkgs.c2ffi}"))' \
+          >> src/c2ffi/c2ffi.lisp
+        '';
+      });
     }
     // optionalAttrs pkgs.config.allowAliases {
       cl-glib_dot_gio = throw "cl-glib_dot_gio was replaced by cl-gio";
