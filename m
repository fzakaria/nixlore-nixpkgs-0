From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] emacs/wrapper: `wrapperSiteLispNative` -> `wrapperNativeLisp`
Date: Mon, 14 Sep 2026 11:26:16 +0000
Message-ID: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
In-Reply-To: <563175@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175/commits/569e3181317dd703646f7ca6702a7b2a1b153f0a
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/build-support/wrapper.nix | 6 +++---
 pkgs/applications/editors/emacs/build-support/wrapper.sh  | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 6c29e4e41d9a..e5abc099d616 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -184,7 +184,7 @@ let
           (funcall restore-path
                    "EMACSLOADPATH" "emacsWithPackages_siteLisp")
           (funcall restore-path
-                   "EMACSNATIVELOADPATH" "emacsWithPackages_siteLispNative")
+                   "EMACSNATIVELOADPATH" "emacsWithPackages_nativeLisp")
           ;; Abuse restore-path for single-item PATH-like variable FONTCONFIG_FILE.
           (funcall restore-path
                    "FONTCONFIG_FILE" "emacsWithPackages_fontconfigFile")
@@ -261,7 +261,7 @@ runCommand (lib.appendToName "with-packages" emacs).name
       substitute ${./wrapper.sh} $out/bin/$progname \
         --subst-var-by bash ${runtimeShell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
-        --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
+        --subst-var-by wrapperNativeLisp "$deps/share/emacs/native-lisp" \
         --subst-var-by wrapperBinDir "$deps/bin" \
         --subst-var-by withFontconfig "${lib.boolToString withFontconfig}" \
         --subst-var-by wrapperFontconfigFile "${fontconfigFile}" \
@@ -291,7 +291,7 @@ runCommand (lib.appendToName "with-packages" emacs).name
       substitute ${./wrapper.sh} $out/Applications/Emacs.app/Contents/MacOS/Emacs \
         --subst-var-by bash ${runtimeShell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
-        --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
+        --subst-var-by wrapperNativeLisp "$deps/share/emacs/native-lisp" \
         --subst-var-by wrapperBinDir "$deps/bin" \
         --subst-var-by withFontconfig "${lib.boolToString withFontconfig}" \
         --subst-var-by wrapperFontconfigFile "${fontconfigFile}" \
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
index 352bebed3945..3130e4fc9227 100755
--- a/pkgs/applications/editors/emacs/build-support/wrapper.sh
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.sh
@@ -34,13 +34,13 @@ then
     do
         if [[ -z $entry && -z $addedNewNativeLoadPath ]]
         then
-            newNativeLoadPath+=(@wrapperSiteLispNative@)
+            newNativeLoadPath+=(@wrapperNativeLisp@)
             addedNewNativeLoadPath=1
         fi
         newNativeLoadPath+=("$entry")
     done <<< "$EMACSNATIVELOADPATH:"
 else
-    newNativeLoadPath+=(@wrapperSiteLispNative@)
+    newNativeLoadPath+=(@wrapperNativeLisp@)
     newNativeLoadPath+=("")
 fi
 
@@ -48,7 +48,7 @@ export EMACSLOADPATH="${newLoadPath[*]}"
 export emacsWithPackages_siteLisp=@wrapperSiteLisp@
 
 export EMACSNATIVELOADPATH="${newNativeLoadPath[*]}"
-export emacsWithPackages_siteLispNative=@wrapperSiteLispNative@
+export emacsWithPackages_nativeLisp=@wrapperNativeLisp@
 
 export emacsWithPackages_invocationDirectory=@wrapperInvocationDirectory@
 export emacsWithPackages_invocationName=@wrapperInvocationName@
