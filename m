From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] emacs: run package-lint when building files of withPackages test
Date: Mon, 28 Sep 2026 02:02:50 +0000
Message-ID: <567720.patch.bc1fce3c72e9@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/bc1fce3c72e950e4a1a1243a390f543d827fb899
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/wrapper-test/default.nix    | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index a51a2ae23a31..df14c558557f 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -12,14 +12,34 @@ let
       pname,
       version ? "0.1.0", # a dummy value
       src ? lib.path.append ./. "${pname}.el",
+      doLint ? true,
     }:
 
     {
       melpaBuild,
+      package-lint,
     }:
     melpaBuild {
       inherit pname version src;
       turnCompilationWarningToError = true;
+
+      packageRequires = lib.optional doLint package-lint;
+
+      doInstallCheck = doLint;
+      preInstallCheck = ''
+        lintEachFile() {
+          find $out/share/emacs \
+            -type f -name '*.el' \
+            -not -name "*-pkg.el" -not -name "*-autoloads.el" \
+            -print0 \
+          | xargs --verbose -0 -I {} -n 1 -P "$NIX_BUILD_CORES" "$@"
+        }
+
+        lintEachFile \
+          emacs --batch \
+            --funcall=package-activate-all \
+            --funcall=package-lint-batch-and-exit "{}"
+      '';
     };
 in
 runCommand "test-emacs-withPackages-wrapper"
@@ -32,8 +52,14 @@ runCommand "test-emacs-withPackages-wrapper"
           pname = "with-packages";
           src = replaceVars ./with-packages.el { inherit (builtins) storeDir; };
         }) { })
-        (epkgs.callPackage (mkEpkg { pname = "early-default"; }) { })
-        (epkgs.callPackage (mkEpkg { pname = "default"; }) { })
+        (epkgs.callPackage (mkEpkg {
+          pname = "early-default";
+          doLint = false; # no need to lint this simple file
+        }) { })
+        (epkgs.callPackage (mkEpkg {
+          pname = "default";
+          doLint = false; # no need to lint this simple file
+        }) { })
         hello
         (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
       ]))
