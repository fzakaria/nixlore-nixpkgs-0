From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] emacs: refactor with-packages.el src as a file in a store path dir
Date: Mon, 28 Sep 2026 02:02:52 +0000
Message-ID: <567720.patch.7be2baa040af@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/7be2baa040af1f7c3c7429d742d93ce3897ea244
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in preparation for running checkdoc as a linter during build.
---
 .../emacs/build-support/wrapper-test/default.nix    | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index df14c558557f..0d029212e58f 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -2,7 +2,7 @@
   runCommand,
   emacs,
   hello,
-  replaceVars,
+  replaceVarsWith,
   lib,
 }:
 
@@ -50,7 +50,16 @@ runCommand "test-emacs-withPackages-wrapper"
         epkgs.flx-ido
         (epkgs.callPackage (mkEpkg {
           pname = "with-packages";
-          src = replaceVars ./with-packages.el { inherit (builtins) storeDir; };
+          src = replaceVarsWith {
+            src = ./with-packages.el;
+            replacements = { inherit (builtins) storeDir; };
+
+            # generate a file in a store path dir
+            #   /nix/store/hash-with-packages.el/with-packages.el
+            # instead of a store path file, which checkdoc doesn't like
+            #   /nix/store/hash-with-packages.el
+            dir = "/";
+          };
         }) { })
         (epkgs.callPackage (mkEpkg {
           pname = "early-default";
