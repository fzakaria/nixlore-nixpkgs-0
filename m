From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] tamarin-prover: migrate to by-name
Date: Mon, 08 Jun 2026 00:19:37 +0000
Message-ID: <529333.patch.c88ffd2d5f6b@nixpkgs.nixlore.dev>
In-Reply-To: <529333@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333/commits/c88ffd2d5f6bf91a4d0525d10d93871edb604101
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/tamarin-prover/default.nix  | 233 -----------------
 pkgs/by-name/ta/tamarin-prover/package.nix    | 237 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   9 -
 3 files changed, 237 insertions(+), 242 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/tamarin-prover/default.nix
 create mode 100644 pkgs/by-name/ta/tamarin-prover/package.nix

diff --git a/pkgs/applications/science/logic/tamarin-prover/default.nix b/pkgs/applications/science/logic/tamarin-prover/default.nix
deleted file mode 100644
index d26ca2578397..000000000000
--- a/pkgs/applications/science/logic/tamarin-prover/default.nix
+++ /dev/null
@@ -1,233 +0,0 @@
-{
-  haskellPackages,
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  # the following are non-haskell dependencies
-  makeWrapper,
-  which,
-  buildNpmPackage,
-  maude,
-  graphviz,
-  glibcLocales,
-}:
-
-let
-  inherit (haskellPackages) mkDerivation;
-
-  version = "1.12.0";
-  src = fetchFromGitHub {
-    owner = "tamarin-prover";
-    repo = "tamarin-prover";
-    tag = version;
-    hash = "sha256-yXJIJENygr/lmkrVap4ohb8Pua4kri+yaD/Dy0Hpwn4=";
-  };
-
-  # tamarin has its own dependencies, but they're kept inside the repo,
-  # no submodules. this factors out the common metadata among all derivations
-  common = pname: src: {
-    inherit pname version src;
-
-    license = lib.licenses.gpl3;
-    homepage = "https://tamarin-prover.github.io";
-    description = "Security protocol verification in the symbolic model";
-    maintainers = [ lib.maintainers.thoughtpolice ];
-    hydraPlatforms = lib.platforms.linux; # maude is broken on darwin
-  };
-
-  # tamarin use symlinks to the LICENSE and Setup.hs files, so for these sublibraries
-  # we set the patchPhase to fix that. otherwise, cabal cries a lot.
-  replaceSymlinks = ''
-    cp --remove-destination ${src}/LICENSE .;
-    cp --remove-destination ${src}/Setup.hs .;
-  '';
-
-  tamarin-prover-utils = mkDerivation (
-    common "tamarin-prover-utils" (src + "/lib/utils")
-    // {
-      postPatch = replaceSymlinks;
-      libraryHaskellDepends = with haskellPackages; [
-        base64-bytestring
-        blaze-builder
-        list-t
-        dlist
-        exceptions
-        fclabels
-        haskellPackages.graphviz
-        safe
-        SHA
-        split
-        syb
-      ];
-    }
-  );
-
-  tamarin-prover-term = mkDerivation (
-    common "tamarin-prover-term" (src + "/lib/term")
-    // {
-      postPatch = replaceSymlinks;
-      libraryHaskellDepends =
-        (with haskellPackages; [
-          attoparsec
-          HUnit
-        ])
-        ++ [ tamarin-prover-utils ];
-    }
-  );
-
-  tamarin-prover-theory = mkDerivation (
-    common "tamarin-prover-theory" (src + "/lib/theory")
-    // {
-      postPatch = replaceSymlinks;
-      doHaddock = false; # broken
-      libraryHaskellDepends =
-        (with haskellPackages; [
-          aeson
-          aeson-pretty
-          parallel
-          uniplate
-          regex-pcre-builtin
-          regex-posix
-          split
-        ])
-        ++ [
-          tamarin-prover-utils
-          tamarin-prover-term
-        ];
-    }
-  );
-
-  tamarin-prover-sapic = mkDerivation (
-    common "tamarin-prover-sapic" (src + "/lib/sapic")
-    // {
-      postPatch = "cp --remove-destination ${src}/LICENSE .";
-      doHaddock = false; # broken
-      libraryHaskellDepends =
-        (with haskellPackages; [
-          raw-strings-qq
-        ])
-        ++ [ tamarin-prover-theory ];
-    }
-  );
-
-  tamarin-prover-accountability = mkDerivation (
-    common "tamarin-prover-accountability" (src + "/lib/accountability")
-    // {
-      postPatch = "cp --remove-destination ${src}/LICENSE .";
-      doHaddock = false; # broken
-      libraryHaskellDepends =
-        (with haskellPackages; [
-          raw-strings-qq
-        ])
-        ++ [
-          tamarin-prover-utils
-          tamarin-prover-term
-          tamarin-prover-theory
-        ];
-    }
-  );
-
-  tamarin-prover-export = mkDerivation (
-    common "tamarin-prover-export" (src + "/lib/export")
-    // {
-      postPatch = "cp --remove-destination ${src}/LICENSE .";
-      doHaddock = false; # broken
-      libraryHaskellDepends = [
-        tamarin-prover-utils
-        tamarin-prover-term
-        tamarin-prover-theory
-        tamarin-prover-sapic
-      ];
-    }
-  );
-
-  tamarin-frontend = buildNpmPackage {
-    pname = "tamarin-frontend";
-    inherit version src;
-
-    sourceRoot = "source/frontend";
-
-    npmDepsHash = "sha256-GJiOCyTUfseZXd5WU018MKjxvrc+UOr7l7ZZSpzCS54=";
-
-    installPhase = ''
-      mkdir -p $out
-      cp dist/* $out/
-    '';
-  };
-
-in
-mkDerivation (
-  common "tamarin-prover" src
-  // {
-    isLibrary = false;
-    isExecutable = true;
-
-    # strip out unneeded deps manually
-    doHaddock = false;
-    enableSharedExecutables = false;
-    postFixup = "rm -rf $out/lib $out/nix-support $out/share/doc";
-
-    preBuild = ''
-      cp ${tamarin-frontend}/*.js data/js/
-      cp ${tamarin-frontend}/*.css data/css/
-    '';
-
-    # wrap the prover to be sure it can find maude, sapic, etc
-    executableToolDepends = [
-      makeWrapper
-      which
-      maude
-      graphviz
-    ];
-    postInstall = ''
-      wrapProgram $out/bin/tamarin-prover \
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive" \
-    ''
-    + ''
-        --prefix PATH : ${
-          lib.makeBinPath [
-            which
-            maude
-            graphviz
-          ]
-        }
-      # so that the package can be used as a vim plugin to install syntax coloration
-      install -Dt $out/share/vim-plugins/tamarin-prover/syntax/ etc/syntax/spthy.vim
-      install etc/filetype.vim -D $out/share/vim-plugins/tamarin-prover/ftdetect/tamarin.vim
-      mkdir -p $out/share/nvim
-      ln -s $out/share/vim-plugins/tamarin-prover $out/share/nvim/site
-      # Emacs SPTHY major mode
-      install -Dt $out/share/emacs/site-lisp etc/spthy-mode.el
-    '';
-
-    checkPhase = "./dist/build/tamarin-prover/tamarin-prover test";
-
-    executableHaskellDepends =
-      (with haskellPackages; [
-        binary-instances
-        binary-orphans
-        blaze-html
-        conduit
-        file-embed
-        gitrev
-        http-types
-        resourcet
-        shakespeare
-        threads
-        wai
-        warp
-        yesod-core
-        yesod-static
-      ])
-      ++ [
-        tamarin-prover-utils
-        tamarin-prover-sapic
-        tamarin-prover-accountability
-        tamarin-prover-export
-        tamarin-prover-term
-        tamarin-prover-theory
-      ];
-  }
-)
diff --git a/pkgs/by-name/ta/tamarin-prover/package.nix b/pkgs/by-name/ta/tamarin-prover/package.nix
new file mode 100644
index 000000000000..f9fc7fbbb31d
--- /dev/null
+++ b/pkgs/by-name/ta/tamarin-prover/package.nix
@@ -0,0 +1,237 @@
+{
+  haskell,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  # the following are non-haskell dependencies
+  makeWrapper,
+  which,
+  buildNpmPackage,
+  maude,
+  graphviz-nox,
+  glibcLocales,
+}:
+
+let
+  # 2025-03-07: dependency fclabels doesn't compile with GHC >= 9.8
+  # https://github.com/sebastiaanvisser/fclabels/issues/46
+  haskellPackages = haskell.packages.ghc96;
+
+  inherit (haskellPackages) mkDerivation;
+
+  version = "1.12.0";
+  src = fetchFromGitHub {
+    owner = "tamarin-prover";
+    repo = "tamarin-prover";
+    tag = version;
+    hash = "sha256-yXJIJENygr/lmkrVap4ohb8Pua4kri+yaD/Dy0Hpwn4=";
+  };
+
+  # tamarin has its own dependencies, but they're kept inside the repo,
+  # no submodules. this factors out the common metadata among all derivations
+  common = pname: src: {
+    inherit pname version src;
+
+    license = lib.licenses.gpl3;
+    homepage = "https://tamarin-prover.github.io";
+    description = "Security protocol verification in the symbolic model";
+    maintainers = [ lib.maintainers.thoughtpolice ];
+    hydraPlatforms = lib.platforms.linux; # maude is broken on darwin
+  };
+
+  # tamarin use symlinks to the LICENSE and Setup.hs files, so for these sublibraries
+  # we set the patchPhase to fix that. otherwise, cabal cries a lot.
+  replaceSymlinks = ''
+    cp --remove-destination ${src}/LICENSE .;
+    cp --remove-destination ${src}/Setup.hs .;
+  '';
+
+  tamarin-prover-utils = mkDerivation (
+    common "tamarin-prover-utils" (src + "/lib/utils")
+    // {
+      postPatch = replaceSymlinks;
+      libraryHaskellDepends = with haskellPackages; [
+        base64-bytestring
+        blaze-builder
+        list-t
+        dlist
+        exceptions
+        fclabels
+        haskellPackages.graphviz
+        safe
+        SHA
+        split
+        syb
+      ];
+    }
+  );
+
+  tamarin-prover-term = mkDerivation (
+    common "tamarin-prover-term" (src + "/lib/term")
+    // {
+      postPatch = replaceSymlinks;
+      libraryHaskellDepends =
+        (with haskellPackages; [
+          attoparsec
+          HUnit
+        ])
+        ++ [ tamarin-prover-utils ];
+    }
+  );
+
+  tamarin-prover-theory = mkDerivation (
+    common "tamarin-prover-theory" (src + "/lib/theory")
+    // {
+      postPatch = replaceSymlinks;
+      doHaddock = false; # broken
+      libraryHaskellDepends =
+        (with haskellPackages; [
+          aeson
+          aeson-pretty
+          parallel
+          uniplate
+          regex-pcre-builtin
+          regex-posix
+          split
+        ])
+        ++ [
+          tamarin-prover-utils
+          tamarin-prover-term
+        ];
+    }
+  );
+
+  tamarin-prover-sapic = mkDerivation (
+    common "tamarin-prover-sapic" (src + "/lib/sapic")
+    // {
+      postPatch = "cp --remove-destination ${src}/LICENSE .";
+      doHaddock = false; # broken
+      libraryHaskellDepends =
+        (with haskellPackages; [
+          raw-strings-qq
+        ])
+        ++ [ tamarin-prover-theory ];
+    }
+  );
+
+  tamarin-prover-accountability = mkDerivation (
+    common "tamarin-prover-accountability" (src + "/lib/accountability")
+    // {
+      postPatch = "cp --remove-destination ${src}/LICENSE .";
+      doHaddock = false; # broken
+      libraryHaskellDepends =
+        (with haskellPackages; [
+          raw-strings-qq
+        ])
+        ++ [
+          tamarin-prover-utils
+          tamarin-prover-term
+          tamarin-prover-theory
+        ];
+    }
+  );
+
+  tamarin-prover-export = mkDerivation (
+    common "tamarin-prover-export" (src + "/lib/export")
+    // {
+      postPatch = "cp --remove-destination ${src}/LICENSE .";
+      doHaddock = false; # broken
+      libraryHaskellDepends = [
+        tamarin-prover-utils
+        tamarin-prover-term
+        tamarin-prover-theory
+        tamarin-prover-sapic
+      ];
+    }
+  );
+
+  tamarin-frontend = buildNpmPackage {
+    pname = "tamarin-frontend";
+    inherit version src;
+
+    sourceRoot = "source/frontend";
+
+    npmDepsHash = "sha256-GJiOCyTUfseZXd5WU018MKjxvrc+UOr7l7ZZSpzCS54=";
+
+    installPhase = ''
+      mkdir -p $out
+      cp dist/* $out/
+    '';
+  };
+
+in
+mkDerivation (
+  common "tamarin-prover" src
+  // {
+    isLibrary = false;
+    isExecutable = true;
+
+    # strip out unneeded deps manually
+    doHaddock = false;
+    enableSharedExecutables = false;
+    postFixup = "rm -rf $out/lib $out/nix-support $out/share/doc";
+
+    preBuild = ''
+      cp ${tamarin-frontend}/*.js data/js/
+      cp ${tamarin-frontend}/*.css data/css/
+    '';
+
+    # wrap the prover to be sure it can find maude, sapic, etc
+    executableToolDepends = [
+      makeWrapper
+      which
+      maude
+      graphviz-nox
+    ];
+    postInstall = ''
+      wrapProgram $out/bin/tamarin-prover \
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive" \
+    ''
+    + ''
+        --prefix PATH : ${
+          lib.makeBinPath [
+            which
+            maude
+            graphviz-nox
+          ]
+        }
+      # so that the package can be used as a vim plugin to install syntax coloration
+      install -Dt $out/share/vim-plugins/tamarin-prover/syntax/ etc/syntax/spthy.vim
+      install etc/filetype.vim -D $out/share/vim-plugins/tamarin-prover/ftdetect/tamarin.vim
+      mkdir -p $out/share/nvim
+      ln -s $out/share/vim-plugins/tamarin-prover $out/share/nvim/site
+      # Emacs SPTHY major mode
+      install -Dt $out/share/emacs/site-lisp etc/spthy-mode.el
+    '';
+
+    checkPhase = "./dist/build/tamarin-prover/tamarin-prover test";
+
+    executableHaskellDepends =
+      (with haskellPackages; [
+        binary-instances
+        binary-orphans
+        blaze-html
+        conduit
+        file-embed
+        gitrev
+        http-types
+        resourcet
+        shakespeare
+        threads
+        wai
+        warp
+        yesod-core
+        yesod-static
+      ])
+      ++ [
+        tamarin-prover-utils
+        tamarin-prover-sapic
+        tamarin-prover-accountability
+        tamarin-prover-export
+        tamarin-prover-term
+        tamarin-prover-theory
+      ];
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72f3e478cbb3..8aea356cda63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3873,15 +3873,6 @@ with pkgs;
     callPackage ../development/tools/misc/coreboot-toolchain { }
   );
 
-  tamarin-prover = (
-    callPackage ../applications/science/logic/tamarin-prover {
-      # 2025-03-07: dependency fclabels doesn't compile with GHC >= 9.8
-      # https://github.com/sebastiaanvisser/fclabels/issues/46
-      haskellPackages = haskell.packages.ghc96;
-      graphviz = graphviz-nox;
-    }
-  );
-
   inherit
     (callPackage ../development/compilers/haxe {
     })
