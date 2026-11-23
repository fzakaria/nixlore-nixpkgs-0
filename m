From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] idris: fix build of Setup.hs with Cabal >= 3.14
Date: Mon, 23 Nov 2026 11:37:31 +0000
Message-ID: <592084.patch.7202ffbbe2ba@nixpkgs.nixlore.dev>
In-Reply-To: <592084@nixpkgs.nixlore.dev>
References: <592084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592084/commits/7202ffbbe2ba761d25184f3a7432d46e274bc4cc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b894680e7c863df8b3a788b5f863a5c60460e349)
---
 .../haskell-modules/configuration-common.nix  | 17 +++++---
 .../patches/idris-Setup-symbolic-paths.patch  | 41 +++++++++++++++++++
 2 files changed, 53 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/idris-Setup-symbolic-paths.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 56b0cb8014bb..1fa43620a16e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1213,11 +1213,18 @@ with haskellLib;
   idris = lib.pipe super.idris [
     dontCheck
     doJailbreak
-    (appendPatch (fetchpatch {
-      name = "idris-bumps.patch";
-      url = "https://github.com/idris-lang/Idris-dev/compare/c99bc9e4af4ea32d2172f873152b76122ee4ee14...cf78f0fb337d50f4f0dba235b6bbe67030f1ff47.patch";
-      hash = "sha256-RCMIRHIAK1PCm4B7v+5gXNd2buHXIqyAxei4bU8+eCk=";
-    }))
+    (appendPatches (
+      [
+        (fetchpatch {
+          name = "idris-bumps.patch";
+          url = "https://github.com/idris-lang/Idris-dev/compare/c99bc9e4af4ea32d2172f873152b76122ee4ee14...cf78f0fb337d50f4f0dba235b6bbe67030f1ff47.patch";
+          hash = "sha256-RCMIRHIAK1PCm4B7v+5gXNd2buHXIqyAxei4bU8+eCk=";
+        })
+      ]
+      ++ lib.optionals (lib.versionAtLeast self.ghc.version "9.12") [
+        ./patches/idris-Setup-symbolic-paths.patch
+      ]
+    ))
   ];
 
   # https://hydra.nixos.org/build/42769611/nixlog/1/raw
diff --git a/pkgs/development/haskell-modules/patches/idris-Setup-symbolic-paths.patch b/pkgs/development/haskell-modules/patches/idris-Setup-symbolic-paths.patch
new file mode 100644
index 000000000000..63b09ce8155b
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/idris-Setup-symbolic-paths.patch
@@ -0,0 +1,41 @@
+Make Setup.hs of idris-1.3.4 compatible with Cabal's symbolic path API (without backwards compat).
+
+--- a/Setup.hs	2026-11-22 16:50:14.414470022 +0100
++++ b/Setup.hs	2026-11-22 17:16:14.537713307 +0100
+@@ -17,6 +17,7 @@
+ import Distribution.Simple.Utils
+ import Distribution.Compiler
+ import Distribution.PackageDescription
++import Distribution.Utils.Path (makeSymbolicPath)
+ import Distribution.Text
+ import Distribution.Verbosity
+ 
+@@ -42,7 +43,7 @@
+ (<//>) = (Px.</>)
+ idrisCmd local = Px.joinPath $ splitDirectories $ ".." <//> ".." <//> buildDir local <//> "idris" <//> "idris"
+ #else
+-idrisCmd local = ".." </> ".." </>  buildDir local </>  "idris" </>  "idris"
++idrisCmd local = ".." </> ".." </>  interpretSymbolicPathLBI local (buildDir local) </>  "idris" </>  "idris"
+ #endif
+ 
+ -- -----------------------------------------------------------------------------
+@@ -186,8 +187,8 @@
+ idrisConfigure _ flags pkgdesc local = do
+     configureRTS
+     withLibLBI pkgdesc local $ \lib libcfg -> do
+-      let libAutogenDir = autogenComponentModulesDir local libcfg
+-      let libDirs = extraLibDirs $ libBuildInfo lib
++      let libAutogenDir = interpretSymbolicPathLBI local $ autogenComponentModulesDir local libcfg
++      let libDirs = map (interpretSymbolicPathLBI local) $ extraLibDirs $ libBuildInfo lib
+       generateBuildFlagsModule verbosity libAutogenDir libDirs
+       generateVersionModule verbosity libAutogenDir (isRelease (configFlags local))
+       if isFreestanding $ configFlags local
+@@ -304,7 +305,7 @@
+ fixPkg pkg target = pkg { dataDir = target }
+ 
+ idrisTestHook args pkg local hooks flags = do
+-  let target = datadir $ L.absoluteInstallDirs pkg local NoCopyDest
++  let target = makeSymbolicPath $ datadir $ L.absoluteInstallDirs pkg local NoCopyDest
+   testHook simpleUserHooks args (fixPkg pkg target) local hooks flags
+ 
+ -- -----------------------------------------------------------------------------
