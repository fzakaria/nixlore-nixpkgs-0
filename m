From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] emacs/wrapper: make deps a variable
Date: Mon, 14 Sep 2026 11:26:12 +0000
Message-ID: <563175.patch.ecec9b3127fb@nixpkgs.nixlore.dev>
In-Reply-To: <563175@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175/commits/ecec9b3127fb6836abc2c52a33202b7612e87c97
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper.nix   | 319 +++++++++---------
 1 file changed, 159 insertions(+), 160 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 2a27d2a3dbbb..ff31835edc9c 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -46,187 +46,186 @@ in
 packagesFun: # packages explicitly requested by the user
 let
   explicitRequires = if lib.isFunction packagesFun then packagesFun self else packagesFun;
-in
-runCommand (lib.appendToName "with-packages" emacs).name
-  {
-    inherit emacs explicitRequires;
-    nativeBuildInputs = [
-      emacs
-      lndir
-      makeBinaryWrapper
-    ];
+  # Store all paths we want to add to emacs here, so that we only need to add
+  # one path to the load lists
+  deps =
+    runCommand "emacs-packages-deps"
+      (
+        {
+          inherit explicitRequires lndir emacs;
+        }
+        // lib.optionalAttrs withNativeCompilation {
+          inherit (emacs) LIBRARY_PATH;
+        }
+      )
+      ''
+        findInputsOld() {
+          local pkg="$1"; shift
+          local var="$1"; shift
+          local propagatedBuildInputsFiles=("$@")
 
-    preferLocalBuild = true;
-    allowSubstitutes = false;
+          # TODO(@Ericson2314): Restore using associative array once Darwin
+          # nix-shell doesn't use impure bash. This should replace the O(n)
+          # case with an O(1) hash map lookup, assuming bash is implemented
+          # well :D.
+          local varSlice="$var[*]"
+          # ''${..-} to hack around old bash empty array problem
+          case " ''${!varSlice-} " in
+              *" $pkg "*) return 0 ;;
+          esac
+          unset -v varSlice
 
-    # Store all paths we want to add to emacs here, so that we only need to add
-    # one path to the load lists
-    deps =
-      runCommand "emacs-packages-deps"
-        (
-          {
-            inherit explicitRequires lndir emacs;
-          }
-          // lib.optionalAttrs withNativeCompilation {
-            inherit (emacs) LIBRARY_PATH;
-          }
-        )
-        ''
-          findInputsOld() {
-            local pkg="$1"; shift
-            local var="$1"; shift
-            local propagatedBuildInputsFiles=("$@")
+          eval "$var"'+=("$pkg")'
 
-            # TODO(@Ericson2314): Restore using associative array once Darwin
-            # nix-shell doesn't use impure bash. This should replace the O(n)
-            # case with an O(1) hash map lookup, assuming bash is implemented
-            # well :D.
-            local varSlice="$var[*]"
-            # ''${..-} to hack around old bash empty array problem
-            case " ''${!varSlice-} " in
-                *" $pkg "*) return 0 ;;
-            esac
-            unset -v varSlice
+          if ! [ -e "$pkg" ]; then
+              echo "build input $pkg does not exist" >&2
+              exit 1
+          fi
 
-            eval "$var"'+=("$pkg")'
+          local file
+          for file in "''${propagatedBuildInputsFiles[@]}"; do
+              file="$pkg/nix-support/$file"
+              [[ -f "$file" ]] || continue
+
+              local pkgNext
+              for pkgNext in $(< "$file"); do
+                  findInputsOld "$pkgNext" "$var" "''${propagatedBuildInputsFiles[@]}"
+              done
+          done
+        }
+        mkdir -p $out/bin
+        mkdir -p $out/share/emacs/site-lisp
+        ${lib.optionalString withNativeCompilation ''
+          mkdir -p $out/share/emacs/native-lisp
+        ''}
+        ${lib.optionalString withTreeSitter ''
+          mkdir -p $out/lib
+        ''}
 
-            if ! [ -e "$pkg" ]; then
-                echo "build input $pkg does not exist" >&2
-                exit 1
-            fi
+        local requires
+        for pkg in $explicitRequires; do
+          findInputsOld $pkg requires propagated-user-env-packages
+        done
+        # requires now holds all requested packages and their transitive dependencies
 
-            local file
-            for file in "''${propagatedBuildInputsFiles[@]}"; do
-                file="$pkg/nix-support/$file"
-                [[ -f "$file" ]] || continue
+        linkPath() {
+          local pkg=$1
+          local origin_path=$2
+          local dest_path=$3
 
-                local pkgNext
-                for pkgNext in $(< "$file"); do
-                    findInputsOld "$pkgNext" "$var" "''${propagatedBuildInputsFiles[@]}"
+          # Add the path to the search path list, but only if it exists.
+          # Executables in /bin are linked by their resolved paths in case they are
+          # relative symlinks (which break when 'lndir'ed as is);
+          # see https://github.com/NixOS/nixpkgs/issues/395442
+          if [[ -d "$pkg/$origin_path" ]]; then
+            case "$origin_path" in
+              bin)
+                for exe in $pkg/$origin_path/*; do
+                  ln -s "$(realpath "$exe")" "$out/$dest_path/$(basename "$exe")"
                 done
-            done
-          }
-          mkdir -p $out/bin
-          mkdir -p $out/share/emacs/site-lisp
+                ;;
+              *) $lndir/bin/lndir -silent "$pkg/$origin_path" "$out/$dest_path";;
+            esac
+          fi
+        }
+
+        linkEmacsPackage() {
+          linkPath "$1" "bin" "bin"
+          linkPath "$1" "share/emacs/site-lisp" "share/emacs/site-lisp"
           ${lib.optionalString withNativeCompilation ''
-            mkdir -p $out/share/emacs/native-lisp
+            linkPath "$1" "share/emacs/native-lisp" "share/emacs/native-lisp"
           ''}
           ${lib.optionalString withTreeSitter ''
-            mkdir -p $out/lib
+            linkPath "$1" "lib" "lib"
           ''}
+        }
 
-          local requires
-          for pkg in $explicitRequires; do
-            findInputsOld $pkg requires propagated-user-env-packages
-          done
-          # requires now holds all requested packages and their transitive dependencies
-
-          linkPath() {
-            local pkg=$1
-            local origin_path=$2
-            local dest_path=$3
+        # Iterate over the array of inputs (avoiding nix's own interpolation)
+        for pkg in "''${requires[@]}"; do
+          linkEmacsPackage $pkg
+        done
 
-            # Add the path to the search path list, but only if it exists.
-            # Executables in /bin are linked by their resolved paths in case they are
-            # relative symlinks (which break when 'lndir'ed as is);
-            # see https://github.com/NixOS/nixpkgs/issues/395442
-            if [[ -d "$pkg/$origin_path" ]]; then
-              case "$origin_path" in
-                bin)
-                  for exe in $pkg/$origin_path/*; do
-                    ln -s "$(realpath "$exe")" "$out/$dest_path/$(basename "$exe")"
-                  done
-                  ;;
-                *) $lndir/bin/lndir -silent "$pkg/$origin_path" "$out/$dest_path";;
-              esac
-            fi
-          }
+        siteStart="$out/share/emacs/site-lisp/site-start.el"
+        siteStartByteCompiled="$siteStart"c
+        subdirs="$out/share/emacs/site-lisp/subdirs.el"
+        subdirsByteCompiled="$subdirs"c
 
-          linkEmacsPackage() {
-            linkPath "$1" "bin" "bin"
-            linkPath "$1" "share/emacs/site-lisp" "share/emacs/site-lisp"
-            ${lib.optionalString withNativeCompilation ''
-              linkPath "$1" "share/emacs/native-lisp" "share/emacs/native-lisp"
-            ''}
-            ${lib.optionalString withTreeSitter ''
-              linkPath "$1" "lib" "lib"
-            ''}
-          }
+        # A dependency may have brought the original siteStart or subdirs, delete
+        # it and create our own
+        # Begin the new site-start.el by loading the original, which sets some
+        # NixOS-specific paths. Paths are searched in the reverse of the order
+        # they are specified in, so user and system profile paths are searched last.
+        rm -f $siteStart $siteStartByteCompiled $subdirs $subdirsByteCompiled
+        cat >"$siteStart" <<EOF
+        ;;; -*- lexical-binding: t -*-
+        (load "$emacs/share/emacs/site-lisp/site-start" nil t)
+        ${lib.optionalString withTreeSitter ''
+          (add-to-list 'treesit-extra-load-path "$out/lib/")
+        ''}
 
-          # Iterate over the array of inputs (avoiding nix's own interpolation)
-          for pkg in "''${requires[@]}"; do
-            linkEmacsPackage $pkg
-          done
-
-          siteStart="$out/share/emacs/site-lisp/site-start.el"
-          siteStartByteCompiled="$siteStart"c
-          subdirs="$out/share/emacs/site-lisp/subdirs.el"
-          subdirsByteCompiled="$subdirs"c
-
-          # A dependency may have brought the original siteStart or subdirs, delete
-          # it and create our own
-          # Begin the new site-start.el by loading the original, which sets some
-          # NixOS-specific paths. Paths are searched in the reverse of the order
-          # they are specified in, so user and system profile paths are searched last.
-          rm -f $siteStart $siteStartByteCompiled $subdirs $subdirsByteCompiled
-          cat >"$siteStart" <<EOF
-          ;;; -*- lexical-binding: t -*-
-          (load "$emacs/share/emacs/site-lisp/site-start" nil t)
-          ${lib.optionalString withTreeSitter ''
-            (add-to-list 'treesit-extra-load-path "$out/lib/")
-          ''}
+        ;; Remove wrapper-added dir from EMACSLOADPATH so it's not propagated
+        ;; to any other Emacsen that might be started as subprocesses.
+        ;; Also do it for EMACSNATIVELOADPATH, which probably unnecessary.
+        (let ((restore-load-path
+               (lambda (load-path-env-var wrapper-dir-env-var)
+                 (when-let* ((wrapper-dir (getenv wrapper-dir-env-var)))
+                   (setenv wrapper-dir-env-var nil)
+                   (when-let* ((env-load-path (getenv load-path-env-var)))
+                     (let* ((env-load-path-list (split-string env-load-path
+                                                              path-separator))
+                            (restored-env-load-path-list (remove wrapper-dir
+                                                                 env-load-path-list)))
+                       (setenv load-path-env-var
+                               (when restored-env-load-path-list
+                                 (string-join restored-env-load-path-list
+                                              path-separator)))))))))
+          (funcall restore-load-path
+                   "EMACSLOADPATH" "emacsWithPackages_siteLisp")
+          (funcall restore-load-path
+                   "EMACSNATIVELOADPATH" "emacsWithPackages_siteLispNative"))
 
-          ;; Remove wrapper-added dir from EMACSLOADPATH so it's not propagated
-          ;; to any other Emacsen that might be started as subprocesses.
-          ;; Also do it for EMACSNATIVELOADPATH, which probably unnecessary.
-          (let ((restore-load-path
-                 (lambda (load-path-env-var wrapper-dir-env-var)
-                   (when-let* ((wrapper-dir (getenv wrapper-dir-env-var)))
-                     (setenv wrapper-dir-env-var nil)
-                     (when-let* ((env-load-path (getenv load-path-env-var)))
-                       (let* ((env-load-path-list (split-string env-load-path
-                                                                path-separator))
-                              (restored-env-load-path-list (remove wrapper-dir
-                                                                   env-load-path-list)))
-                         (setenv load-path-env-var
-                                 (when restored-env-load-path-list
-                                   (string-join restored-env-load-path-list
-                                                path-separator)))))))))
-            (funcall restore-load-path
-                     "EMACSLOADPATH" "emacsWithPackages_siteLisp")
-            (funcall restore-load-path
-                     "EMACSNATIVELOADPATH" "emacsWithPackages_siteLispNative"))
+        (let ((set-from-env (lambda (symbol env-var &optional modify)
+                              (when-let* ((value (getenv env-var)))
+                                (set symbol (funcall (or modify #'identity) value))
+                                (setenv env-var nil)))))
+          (funcall set-from-env
+                   'invocation-directory "emacsWithPackages_invocationDirectory"
+                   #'file-name-as-directory)
+          (funcall set-from-env
+                   'invocation-name "emacsWithPackages_invocationName"))
+        EOF
 
-          (let ((set-from-env (lambda (symbol env-var &optional modify)
-                                (when-let* ((value (getenv env-var)))
-                                  (set symbol (funcall (or modify #'identity) value))
-                                  (setenv env-var nil)))))
-            (funcall set-from-env
-                     'invocation-directory "emacsWithPackages_invocationDirectory"
-                     #'file-name-as-directory)
-            (funcall set-from-env
-                     'invocation-name "emacsWithPackages_invocationName"))
-          EOF
+        # Generate a subdirs.el that statically adds all subdirectories to load-path.
+        cat >"$subdirs" <<EOF
+        ;;; -*- lexical-binding: t -*-
+        EOF
+        $emacs/bin/emacs \
+          --batch \
+          --load ${./mk-wrapper-subdirs.el} \
+          --eval "(prin1 (macroexpand-1 '(mk-subdirs-expr \"$out/share/emacs/site-lisp\")))" \
+          >> "$subdirs"
 
-          # Generate a subdirs.el that statically adds all subdirectories to load-path.
-          cat >"$subdirs" <<EOF
-          ;;; -*- lexical-binding: t -*-
-          EOF
-          $emacs/bin/emacs \
-            --batch \
-            --load ${./mk-wrapper-subdirs.el} \
-            --eval "(prin1 (macroexpand-1 '(mk-subdirs-expr \"$out/share/emacs/site-lisp\")))" \
-            >> "$subdirs"
+        # Byte-compiling improves start-up time only slightly, but costs nothing.
+        $emacs/bin/emacs --batch -f batch-byte-compile "$siteStart" "$subdirs"
 
-          # Byte-compiling improves start-up time only slightly, but costs nothing.
-          $emacs/bin/emacs --batch -f batch-byte-compile "$siteStart" "$subdirs"
+        ${lib.optionalString withNativeCompilation ''
+          $emacs/bin/emacs --batch \
+            --eval "(add-to-list 'native-comp-eln-load-path \"$out/share/emacs/native-lisp/\")" \
+            -f batch-native-compile "$siteStart" "$subdirs"
+        ''}
+      '';
+in
+runCommand (lib.appendToName "with-packages" emacs).name
+  {
+    inherit emacs explicitRequires deps;
+    nativeBuildInputs = [
+      emacs
+      lndir
+      makeBinaryWrapper
+    ];
 
-          ${lib.optionalString withNativeCompilation ''
-            $emacs/bin/emacs --batch \
-              --eval "(add-to-list 'native-comp-eln-load-path \"$out/share/emacs/native-lisp/\")" \
-              -f batch-native-compile "$siteStart" "$subdirs"
-          ''}
-        '';
+    preferLocalBuild = true;
+    allowSubstitutes = false;
 
     inherit (emacs) meta;
   }
