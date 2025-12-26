From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc{914,HEAD}: fix Cabal Paths_ patch for darwin
Date: Fri, 26 Dec 2025 09:53:29 +0000
Message-ID: <473876.c3692608872@nixpkgs.nixlore.dev>
In-Reply-To: <473876@nixpkgs.nixlore.dev>
References: <473876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473876#issuecomment-3692608872
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- pkgs/development/compilers/ghc/Cabal-3.12-paths-fix-cycle-aarch64-darwin.patch	2025-11-16 11:05:53.075872292 +0100
+++ pkgs/development/compilers/ghc/Cabal-3.16-paths-fix-cycle-aarch64-darwin.patch	2025-12-26 10:52:07.480346941 +0100
@@ -1,21 +1,21 @@
-This patch is based on https://github.com/sternenseemann/cabal/compare/Cabal-v3.12.0.0..e836ef53c1f80bf99a70f9c4ee5976e9f3830215
-and has been postprocessed with `filterdiff --strip=1 --addoldprefix=a/libraries/Cabal/ --addnewprefix=b/libraries/Cabal/`.
+This patch is based on https://github.com/sternenseemann/cabal/tree/sterni-cabal-3.16-for-aarch64-darwin and has been created using
+git diff 77afa40961a686d36717604864b4c48ed5233bea eeed4f92625bbe2dbfb57f51d953e3b9a495d884 --patch --src-prefix=a/libraries/Cabal/ --dst-prefix=b/libraries/Cabal/
 
 Reasoning and explanation of the patch can be found in the comment in the diff for PathsModule.hs below.
 
-diffCabal/src/Distribution/Simple/Build/PathsModule.hs b/Cabal/src/Distribution/Simple/Build/PathsModule.hs
-index 892e5bd38..391f5b130 100644
+diff --git a/libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule.hs b/libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule.hs
+index 9392acf3c..3417e613a 100644
 --- a/libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule.hs
 +++ b/libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule.hs
-@@ -51,6 +51,7 @@ generatePathsModule pkg_descr lbi clbi =
-       , Z.zIsWindows = isWindows
+@@ -52,6 +52,7 @@ generatePathsModule pkg_descr lbi clbi =
        , Z.zIsI386 = buildArch == I386
        , Z.zIsX8664 = buildArch == X86_64
+       , Z.zIsAArch64 = buildArch == AArch64
 +      , Z.zOr = (||)
        , Z.zNot = not
        , Z.zManglePkgName = showPkgName
        , Z.zPrefix = show flat_prefix
-@@ -60,8 +61,110 @@ generatePathsModule pkg_descr lbi clbi =
+@@ -61,8 +62,110 @@ generatePathsModule pkg_descr lbi clbi =
        , Z.zDatadir = zDatadir
        , Z.zLibexecdir = zLibexecdir
        , Z.zSysconfdir = zSysconfdir
@@ -103,7 +103,7 @@
 +        Just b -> b
 +        Nothing -> error "panic! BUG in Cabal Paths_ patch for aarch64-darwin, report this at https://github.com/nixos/nixpkgs/issues"
 +
-+    -- This is a comma separated list of all functions that have been emitted.
++    -- This is a comma separated list of all functions that have been omitted.
 +    -- This is included in a GHC warning which will be attached to the `Paths_*`
 +    -- module in case we are dropping any `get*Dir` functions that would
 +    -- normally exist.
@@ -126,11 +126,11 @@
      supports_cpp = supports_language_pragma
      supports_rebindable_syntax = ghc_newer_than (mkVersion [7, 0, 1])
      supports_language_pragma = ghc_newer_than (mkVersion [6, 6, 1])
-diffCabal/src/Distribution/Simple/Build/PathsModule/Z.hs b/Cabal/src/Distribution/Simple/Build/PathsModule/Z.hs
-index 25c924720..a8278675e 100644
+diff --git a/libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule/Z.hs b/libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule/Z.hs
+index 8f33717bb..b89775893 100644
 --- a/libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule/Z.hs
 +++ b/libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule/Z.hs
-@@ -19,6 +19,14 @@ data Z
+@@ -20,6 +20,14 @@ data Z
           zDatadir :: FilePath,
           zLibexecdir :: FilePath,
           zSysconfdir :: FilePath,
@@ -145,8 +145,8 @@
           zNot :: (Bool -> Bool),
           zManglePkgName :: (PackageName -> String)}
      deriving Generic
-@@ -54,10 +62,51 @@ render z_root = execWriter $ do
-   tell "{-# OPTIONS_GHC -w #-}\n"
+@@ -74,10 +82,51 @@ render z_root = execWriter $ do
+   tell "\n"
    tell "module Paths_"
    tell (zManglePkgName z_root (zPackageName z_root))
 -  tell " (\n"
@@ -200,18 +200,67 @@
    tell "  ) where\n"
    tell "\n"
    if (zNot z_root (zAbsolute z_root))
-@@ -106,12 +155,15 @@ render z_root = execWriter $ do
+@@ -126,57 +175,19 @@ render z_root = execWriter $ do
    tell (zVersionDigits z_root)
    tell " []\n"
    tell "\n"
+-  tell "-- |If the argument is a filename, the result is the name of a corresponding\n"
+-  tell "-- file on the system on which the program is running, if the file were listed\n"
+-  tell "-- in the @data-files@ field of the package's Cabal package description file.\n"
+-  tell "-- No check is performed that the given filename is listed in that field.\n"
 -  tell "getDataFileName :: FilePath -> IO FilePath\n"
 -  tell "getDataFileName name = do\n"
 -  tell "  dir <- getDataDir\n"
 -  tell "  return (dir `joinFileName` name)\n"
 -  tell "\n"
--  tell "getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir :: IO FilePath\n"
+-  tell "-- |The location of the directory specified by Cabal's @--bindir@ option (where\n"
+-  tell "-- executables that the user might invoke are installed). This can be overridden\n"
+-  tell "-- at runtime using the environment variable "
+-  tell (zManglePkgName z_root (zPackageName z_root))
+-  tell "_bindir.\n"
+-  tell "getBinDir :: IO FilePath\n"
+-  tell "\n"
+-  tell "-- |The location of the directory specified by Cabal's @--libdir@ option (where\n"
+-  tell "-- object libraries are installed). This can be overridden at runtime using the\n"
+-  tell "-- environment variable "
+-  tell (zManglePkgName z_root (zPackageName z_root))
+-  tell "_libdir.\n"
+-  tell "getLibDir :: IO FilePath\n"
+-  tell "\n"
+-  tell "-- |The location of the directory specified by Cabal's @--dynlibdir@ option\n"
+-  tell "-- (where dynamic libraries are installed). This can be overridden at runtime\n"
+-  tell "-- using the environment variable "
+-  tell (zManglePkgName z_root (zPackageName z_root))
+-  tell "_dynlibdir.\n"
+-  tell "getDynLibDir :: IO FilePath\n"
+-  tell "\n"
+-  tell "-- |The location of the directory specified by Cabal's @--datadir@ option (where\n"
+-  tell "-- architecture-independent data files are installed). This can be overridden at\n"
+-  tell "-- runtime using the environment variable "
+-  tell (zManglePkgName z_root (zPackageName z_root))
+-  tell "_datadir.\n"
+-  tell "getDataDir :: IO FilePath\n"
+-  tell "\n"
+-  tell "-- |The location of the directory specified by Cabal's @--libexedir@ option\n"
+-  tell "-- (where executables that are not expected to be invoked directly by the user\n"
+-  tell "-- are installed). This can be overridden at runtime using the environment\n"
+-  tell "-- variable "
+-  tell (zManglePkgName z_root (zPackageName z_root))
+-  tell "_libexedir.\n"
+-  tell "getLibexecDir :: IO FilePath\n"
+-  tell "\n"
+-  tell "-- |The location of the directory specified by Cabal's @--sysconfdir@ option\n"
+-  tell "-- (where configuration files are installed). This can be overridden at runtime\n"
+-  tell "-- using the environment variable "
+-  tell (zManglePkgName z_root (zPackageName z_root))
+-  tell "_sysconfdir.\n"
+-  tell "getSysconfDir :: IO FilePath\n"
 +  if (zOr z_root (zNot z_root (zAbsolute z_root)) (zShouldEmitDataDir z_root))
 +  then do
++    tell "-- |If the argument is a filename, the result is the name of a corresponding\n"
++    tell "-- file on the system on which the program is running, if the file were listed\n"
++    tell "-- in the @data-files@ field of the package's Cabal package description file.\n"
++    tell "-- No check is performed that the given filename is listed in that field.\n"
 +    tell "getDataFileName :: FilePath -> IO FilePath\n"
 +    tell "getDataFileName name = do\n"
 +    tell "  dir <- getDataDir\n"
@@ -222,7 +271,7 @@
    tell "\n"
    let
      z_var0_function_defs = do
-@@ -139,6 +191,7 @@ render z_root = execWriter $ do
+@@ -204,6 +215,7 @@ render z_root = execWriter $ do
    tell "\n"
    if (zRelocatable z_root)
    then do
@@ -230,45 +279,76 @@
      tell "\n"
      tell "getPrefixDirReloc :: FilePath -> IO FilePath\n"
      tell "getPrefixDirReloc dirRel = do\n"
-@@ -148,31 +201,37 @@ render z_root = execWriter $ do
+@@ -213,31 +225,68 @@ render z_root = execWriter $ do
      tell (zBindir z_root)
      tell ") `joinFileName` dirRel)\n"
      tell "\n"
++    tell "-- |The location of the directory specified by Cabal's @--bindir@ option (where\n"
++    tell "-- executables that the user might invoke are installed). This can be overridden\n"
++    tell "-- at runtime using the environment variable "
++    tell (zManglePkgName z_root (zPackageName z_root))
++    tell "_bindir.\n"
 +    tell "getBinDir     :: IO FilePath\n"
      tell "getBinDir     = catchIO (getEnv \""
      tell (zManglePkgName z_root (zPackageName z_root))
      tell "_bindir\")     (\\_ -> getPrefixDirReloc $ "
      tell (zBindir z_root)
      tell ")\n"
++    tell "-- |The location of the directory specified by Cabal's @--libdir@ option (where\n"
++    tell "-- object libraries are installed). This can be overridden at runtime using the\n"
++    tell "-- environment variable "
++    tell (zManglePkgName z_root (zPackageName z_root))
++    tell "_libdir.\n"
 +    tell "getLibDir     :: IO FilePath\n"
      tell "getLibDir     = catchIO (getEnv \""
      tell (zManglePkgName z_root (zPackageName z_root))
      tell "_libdir\")     (\\_ -> getPrefixDirReloc $ "
      tell (zLibdir z_root)
      tell ")\n"
++    tell "-- |The location of the directory specified by Cabal's @--dynlibdir@ option\n"
++    tell "-- (where dynamic libraries are installed). This can be overridden at runtime\n"
++    tell "-- using the environment variable "
++    tell (zManglePkgName z_root (zPackageName z_root))
++    tell "_dynlibdir.\n"
 +    tell "getDynLibDir  :: IO FilePath\n"
      tell "getDynLibDir  = catchIO (getEnv \""
      tell (zManglePkgName z_root (zPackageName z_root))
      tell "_dynlibdir\")  (\\_ -> getPrefixDirReloc $ "
      tell (zDynlibdir z_root)
      tell ")\n"
++    tell "-- |The location of the directory specified by Cabal's @--datadir@ option (where\n"
++    tell "-- architecture-independent data files are installed). This can be overridden at\n"
++    tell "-- runtime using the environment variable "
++    tell (zManglePkgName z_root (zPackageName z_root))
++    tell "_datadir.\n"
 +    tell "getDataDir    :: IO FilePath\n"
      tell "getDataDir    = catchIO (getEnv \""
      tell (zManglePkgName z_root (zPackageName z_root))
      tell "_datadir\")    (\\_ -> getPrefixDirReloc $ "
      tell (zDatadir z_root)
      tell ")\n"
++    tell "-- |The location of the directory specified by Cabal's @--libexedir@ option\n"
++    tell "-- (where executables that are not expected to be invoked directly by the user\n"
++    tell "-- are installed). This can be overridden at runtime using the environment\n"
++    tell "-- variable "
++    tell (zManglePkgName z_root (zPackageName z_root))
++    tell "_libexedir.\n"
 +    tell "getLibexecDir :: IO FilePath\n"
      tell "getLibexecDir = catchIO (getEnv \""
      tell (zManglePkgName z_root (zPackageName z_root))
      tell "_libexecdir\") (\\_ -> getPrefixDirReloc $ "
      tell (zLibexecdir z_root)
      tell ")\n"
++    tell "-- |The location of the directory specified by Cabal's @--sysconfdir@ option\n"
++    tell "-- (where configuration files are installed). This can be overridden at runtime\n"
++    tell "-- using the environment variable "
++    tell (zManglePkgName z_root (zPackageName z_root))
++    tell "_sysconfdir.\n"
 +    tell "getSysconfDir :: IO FilePath\n"
      tell "getSysconfDir = catchIO (getEnv \""
      tell (zManglePkgName z_root (zPackageName z_root))
      tell "_sysconfdir\") (\\_ -> getPrefixDirReloc $ "
-@@ -186,72 +245,119 @@ render z_root = execWriter $ do
+@@ -251,72 +300,186 @@ render z_root = execWriter $ do
      if (zAbsolute z_root)
      then do
        tell "\n"
@@ -279,9 +359,14 @@
        tell "\n"
 -      tell "libdir     = "
 -      tell (zLibdir z_root)
--      tell "\n"
+       tell "\n"
 -      tell "dynlibdir  = "
 -      tell (zDynlibdir z_root)
++      tell "-- |The location of the directory specified by Cabal's @--bindir@ option (where\n"
++      tell "-- executables that the user might invoke are installed). This can be overridden\n"
++      tell "-- at runtime using the environment variable "
++      tell (zManglePkgName z_root (zPackageName z_root))
++      tell "_bindir.\n"
 +      tell "getBinDir     :: IO FilePath\n"
 +      tell "getBinDir     = catchIO (getEnv \""
 +      tell (zManglePkgName z_root (zPackageName z_root))
@@ -295,6 +380,12 @@
 +        tell "libdir     = "
 +        tell (zLibdir z_root)
 +        tell "\n"
++        tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--libdir@ option (where\n"
++        tell "-- object libraries are installed). This can be overridden at runtime using the\n"
++        tell "-- environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_libdir.\n"
 +        tell "getLibDir     :: IO FilePath\n"
 +        tell "getLibDir     = catchIO (getEnv \""
 +        tell (zManglePkgName z_root (zPackageName z_root))
@@ -311,6 +402,11 @@
 +        tell "dynlibdir  = "
 +        tell (zDynlibdir z_root)
 +        tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--dynlibdir@ option\n"
++        tell "-- (where dynamic libraries are installed). This can be overridden at runtime\n"
++        tell "-- using the environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_dynlibdir.\n"
 +        tell "getDynLibDir  :: IO FilePath\n"
 +        tell "getDynLibDir  = catchIO (getEnv \""
 +        tell (zManglePkgName z_root (zPackageName z_root))
@@ -327,6 +423,12 @@
 +        tell "datadir    = "
 +        tell (zDatadir z_root)
 +        tell "\n"
++        tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--datadir@ option (where\n"
++        tell "-- architecture-independent data files are installed). This can be overridden at\n"
++        tell "-- runtime using the environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_datadir.\n"
 +        tell "getDataDir    :: IO FilePath\n"
 +        tell "getDataDir    = catchIO (getEnv \""
 +        tell (zManglePkgName z_root (zPackageName z_root))
@@ -341,6 +443,13 @@
 +        tell "libexecdir = "
 +        tell (zLibexecdir z_root)
 +        tell "\n"
++        tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--libexedir@ option\n"
++        tell "-- (where executables that are not expected to be invoked directly by the user\n"
++        tell "-- are installed). This can be overridden at runtime using the environment\n"
++        tell "-- variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_libexedir.\n"
 +        tell "getLibexecDir :: IO FilePath\n"
 +        tell "getLibexecDir = catchIO (getEnv \""
 +        tell (zManglePkgName z_root (zPackageName z_root))
@@ -373,6 +482,12 @@
 +        tell "sysconfdir = "
 +        tell (zSysconfdir z_root)
 +        tell "\n"
++        tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--sysconfdir@ option\n"
++        tell "-- (where configuration files are installed). This can be overridden at runtime\n"
++        tell "-- using the environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_sysconfdir.\n"
 +        tell "getSysconfDir :: IO FilePath\n"
 +        tell "getSysconfDir = catchIO (getEnv \""
 +        tell (zManglePkgName z_root (zPackageName z_root))
@@ -392,37 +507,68 @@
          tell (zPrefix z_root)
          tell "\n"
          tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--bindir@ option (where\n"
++        tell "-- executables that the user might invoke are installed). This can be overridden\n"
++        tell "-- at runtime using the environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_bindir.\n"
 +        tell "getBinDir     :: IO FilePath\n"
          tell "getBinDir     = getPrefixDirRel $ "
          tell (zBindir z_root)
          tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--libdir@ option (where\n"
++        tell "-- object libraries are installed). This can be overridden at runtime using the\n"
++        tell "-- environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_libdir.\n"
 +        tell "getLibDir     :: IO FilePath\n"
          tell "getLibDir     = "
          tell (zLibdir z_root)
          tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--dynlibdir@ option\n"
++        tell "-- (where dynamic libraries are installed). This can be overridden at runtime\n"
++        tell "-- using the environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_dynlibdir.\n"
 +        tell "getDynLibDir  :: IO FilePath\n"
          tell "getDynLibDir  = "
          tell (zDynlibdir z_root)
          tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--datadir@ option (where\n"
++        tell "-- architecture-independent data files are installed). This can be overridden at\n"
++        tell "-- runtime using the environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_datadir.\n"
 +        tell "getDataDir    :: IO FilePath\n"
          tell "getDataDir    = catchIO (getEnv \""
          tell (zManglePkgName z_root (zPackageName z_root))
          tell "_datadir\")    (\\_ -> "
          tell (zDatadir z_root)
          tell ")\n"
++        tell "-- |The location of the directory specified by Cabal's @--libexedir@ option\n"
++        tell "-- (where executables that are not expected to be invoked directly by the user\n"
++        tell "-- are installed). This can be overridden at runtime using the environment\n"
++        tell "-- variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_libexedir.\n"
 +        tell "getLibexecDir :: IO FilePath\n"
          tell "getLibexecDir = "
          tell (zLibexecdir z_root)
          tell "\n"
++        tell "-- |The location of the directory specified by Cabal's @--sysconfdir@ option\n"
++        tell "-- (where configuration files are installed). This can be overridden at runtime\n"
++        tell "-- using the environment variable "
++        tell (zManglePkgName z_root (zPackageName z_root))
++        tell "_sysconfdir.\n"
 +        tell "getSysconfDir :: IO FilePath\n"
          tell "getSysconfDir = "
          tell (zSysconfdir z_root)
          tell "\n"
-diffcabal-dev-scripts/src/GenPathsModule.hs b/cabal-dev-scripts/src/GenPathsModule.hs
-index 46ef779e2..e9f5e099f 100644
+diff --git a/libraries/Cabal/cabal-dev-scripts/src/GenPathsModule.hs b/libraries/Cabal/cabal-dev-scripts/src/GenPathsModule.hs
+index 7c5c947a5..3b7a67498 100644
 --- a/libraries/Cabal/cabal-dev-scripts/src/GenPathsModule.hs
 +++ b/libraries/Cabal/cabal-dev-scripts/src/GenPathsModule.hs
-@@ -41,6 +41,16 @@ $(capture "decls" [d|
+@@ -42,6 +42,16 @@ $(capture "decls" [d|
          , zLibexecdir :: FilePath
          , zSysconfdir :: FilePath
  
@@ -439,14 +585,14 @@
          , zNot                        :: Bool -> Bool
          , zManglePkgName              :: PackageName -> String
          }
-difftemplates/Paths_pkg.template.hs b/templates/Paths_pkg.template.hs
-index 8e1e03d27..cc5c86701 100644
+diff --git a/libraries/Cabal/templates/Paths_pkg.template.hs b/libraries/Cabal/templates/Paths_pkg.template.hs
+index a9b02b0ef..d99252a29 100644
 --- a/libraries/Cabal/templates/Paths_pkg.template.hs
 +++ b/libraries/Cabal/templates/Paths_pkg.template.hs
-@@ -14,10 +14,31 @@
- {% endif %}
- {-# OPTIONS_GHC -fno-warn-missing-import-lists #-}
- {-# OPTIONS_GHC -w #-}
+@@ -31,10 +31,31 @@ For further information about Cabal's options for its configuration step, and
+ their default values, see the Cabal User Guide.
+ -}
+ 
 -module Paths_{{ manglePkgName packageName }} (
 +module Paths_{{ manglePkgName packageName }}
 +  {% if shouldEmitWarning %}{-# WARNING {{ warning }} #-}{% endif %}
@@ -478,22 +624,54 @@
    ) where
  
  {% if not absolute %}
-@@ -56,12 +77,12 @@ catchIO = Exception.catch
+@@ -73,6 +94,7 @@ catchIO = Exception.catch
  version :: Version
  version = Version {{ versionDigits }} []
  
 +{% if or (not absolute) shouldEmitDataDir %}
- getDataFileName :: FilePath -> IO FilePath
+ -- |If the argument is a filename, the result is the name of a corresponding
+ -- file on the system on which the program is running, if the file were listed
+ -- in the @data-files@ field of the package's Cabal package description file.
+@@ -81,37 +103,7 @@ getDataFileName :: FilePath -> IO FilePath
  getDataFileName name = do
    dir <- getDataDir
    return (dir `joinFileName` name)
 -
--getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir :: IO FilePath
+--- |The location of the directory specified by Cabal's @--bindir@ option (where
+--- executables that the user might invoke are installed). This can be overridden
+--- at runtime using the environment variable {{ manglePkgName packageName }}_bindir.
+-getBinDir :: IO FilePath
+-
+--- |The location of the directory specified by Cabal's @--libdir@ option (where
+--- object libraries are installed). This can be overridden at runtime using the
+--- environment variable {{ manglePkgName packageName }}_libdir.
+-getLibDir :: IO FilePath
+-
+--- |The location of the directory specified by Cabal's @--dynlibdir@ option
+--- (where dynamic libraries are installed). This can be overridden at runtime
+--- using the environment variable {{ manglePkgName packageName }}_dynlibdir.
+-getDynLibDir :: IO FilePath
+-
+--- |The location of the directory specified by Cabal's @--datadir@ option (where
+--- architecture-independent data files are installed). This can be overridden at
+--- runtime using the environment variable {{ manglePkgName packageName }}_datadir.
+-getDataDir :: IO FilePath
+-
+--- |The location of the directory specified by Cabal's @--libexedir@ option
+--- (where executables that are not expected to be invoked directly by the user
+--- are installed). This can be overridden at runtime using the environment
+--- variable {{ manglePkgName packageName }}_libexedir.
+-getLibexecDir :: IO FilePath
+-
+--- |The location of the directory specified by Cabal's @--sysconfdir@ option
+--- (where configuration files are installed). This can be overridden at runtime
+--- using the environment variable {{ manglePkgName packageName }}_sysconfdir.
+-getSysconfDir :: IO FilePath
 +{% endif %}
  
  {% defblock function_defs %}
  minusFileName :: FilePath -> String -> FilePath
-@@ -90,48 +111,93 @@ splitFileName p = (reverse (path2++drive), reverse fname)
+@@ -140,48 +132,155 @@ splitFileName p = (reverse (path2++drive), reverse fname)
  
  {% if relocatable %}
  
@@ -507,16 +685,35 @@
    let (dir,_) = splitFileName exePath
    return ((dir `minusFileName` {{ bindir }}) `joinFileName` dirRel)
  
++-- |The location of the directory specified by Cabal's @--bindir@ option (where
++-- executables that the user might invoke are installed). This can be overridden
++-- at runtime using the environment variable {{ manglePkgName packageName }}_bindir.
 +getBinDir     :: IO FilePath
  getBinDir     = catchIO (getEnv "{{ manglePkgName packageName }}_bindir")     (\_ -> getPrefixDirReloc $ {{ bindir }})
++-- |The location of the directory specified by Cabal's @--libdir@ option (where
++-- object libraries are installed). This can be overridden at runtime using the
++-- environment variable {{ manglePkgName packageName }}_libdir.
 +getLibDir     :: IO FilePath
  getLibDir     = catchIO (getEnv "{{ manglePkgName packageName }}_libdir")     (\_ -> getPrefixDirReloc $ {{ libdir }})
++-- |The location of the directory specified by Cabal's @--dynlibdir@ option
++-- (where dynamic libraries are installed). This can be overridden at runtime
++-- using the environment variable {{ manglePkgName packageName }}_dynlibdir.
 +getDynLibDir  :: IO FilePath
  getDynLibDir  = catchIO (getEnv "{{ manglePkgName packageName }}_dynlibdir")  (\_ -> getPrefixDirReloc $ {{ dynlibdir }})
++-- |The location of the directory specified by Cabal's @--datadir@ option (where
++-- architecture-independent data files are installed). This can be overridden at
++-- runtime using the environment variable {{ manglePkgName packageName }}_datadir.
 +getDataDir    :: IO FilePath
  getDataDir    = catchIO (getEnv "{{ manglePkgName packageName }}_datadir")    (\_ -> getPrefixDirReloc $ {{ datadir }})
++-- |The location of the directory specified by Cabal's @--libexedir@ option
++-- (where executables that are not expected to be invoked directly by the user
++-- are installed). This can be overridden at runtime using the environment
++-- variable {{ manglePkgName packageName }}_libexedir.
 +getLibexecDir :: IO FilePath
  getLibexecDir = catchIO (getEnv "{{ manglePkgName packageName }}_libexecdir") (\_ -> getPrefixDirReloc $ {{ libexecdir }})
++-- |The location of the directory specified by Cabal's @--sysconfdir@ option
++-- (where configuration files are installed). This can be overridden at runtime
++-- using the environment variable {{ manglePkgName packageName }}_sysconfdir.
 +getSysconfDir :: IO FilePath
  getSysconfDir = catchIO (getEnv "{{ manglePkgName packageName }}_sysconfdir") (\_ -> getPrefixDirReloc $ {{ sysconfdir }})
  
@@ -532,13 +729,20 @@
 -datadir    = {{ datadir }}
 -libexecdir = {{ libexecdir }}
 -sysconfdir = {{ sysconfdir }}
--
+ 
++-- |The location of the directory specified by Cabal's @--bindir@ option (where
++-- executables that the user might invoke are installed). This can be overridden
++-- at runtime using the environment variable {{ manglePkgName packageName }}_bindir.
 +getBinDir     :: IO FilePath
  getBinDir     = catchIO (getEnv "{{ manglePkgName packageName }}_bindir")     (\_ -> return bindir)
 +
 +{% if shouldEmitLibDir %}
 +libdir     :: FilePath
 +libdir     = {{ libdir }}
++
++-- |The location of the directory specified by Cabal's @--libdir@ option (where
++-- object libraries are installed). This can be overridden at runtime using the
++-- environment variable {{ manglePkgName packageName }}_libdir.
 +getLibDir     :: IO FilePath
  getLibDir     = catchIO (getEnv "{{ manglePkgName packageName }}_libdir")     (\_ -> return libdir)
 +{% endif %}
@@ -546,6 +750,9 @@
 +{% if shouldEmitDynLibDir %}
 +dynlibdir  :: FilePath
 +dynlibdir  = {{ dynlibdir }}
++-- |The location of the directory specified by Cabal's @--dynlibdir@ option
++-- (where dynamic libraries are installed). This can be overridden at runtime
++-- using the environment variable {{ manglePkgName packageName }}_dynlibdir.
 +getDynLibDir  :: IO FilePath
  getDynLibDir  = catchIO (getEnv "{{ manglePkgName packageName }}_dynlibdir")  (\_ -> return dynlibdir)
 +{% endif %}
@@ -553,6 +760,10 @@
 +{% if shouldEmitDataDir %}
 +datadir    :: FilePath
 +datadir    = {{ datadir }}
++
++-- |The location of the directory specified by Cabal's @--datadir@ option (where
++-- architecture-independent data files are installed). This can be overridden at
++-- runtime using the environment variable {{ manglePkgName packageName }}_datadir.
 +getDataDir    :: IO FilePath
  getDataDir    = catchIO (getEnv "{{ manglePkgName packageName }}_datadir")    (\_ -> return datadir)
 +{% endif %}
@@ -560,6 +771,11 @@
 +{% if shouldEmitLibexecDir %}
 +libexecdir :: FilePath
 +libexecdir = {{ libexecdir }}
++
++-- |The location of the directory specified by Cabal's @--libexedir@ option
++-- (where executables that are not expected to be invoked directly by the user
++-- are installed). This can be overridden at runtime using the environment
++-- variable {{ manglePkgName packageName }}_libexedir.
 +getLibexecDir :: IO FilePath
  getLibexecDir = catchIO (getEnv "{{ manglePkgName packageName }}_libexecdir") (\_ -> return libexecdir)
 +{% endif %}
@@ -567,6 +783,10 @@
 +{% if shouldEmitSysconfDir %}
 +sysconfdir :: FilePath
 +sysconfdir = {{ sysconfdir }}
++
++-- |The location of the directory specified by Cabal's @--sysconfdir@ option
++-- (where configuration files are installed). This can be overridden at runtime
++-- using the environment variable {{ manglePkgName packageName }}_sysconfdir.
 +getSysconfDir :: IO FilePath
  getSysconfDir = catchIO (getEnv "{{ manglePkgName packageName }}_sysconfdir") (\_ -> return sysconfdir)
 +{% endif %}
@@ -580,16 +800,35 @@
  prefix :: FilePath
  prefix = {{ prefix }}
  
++-- |The location of the directory specified by Cabal's @--bindir@ option (where
++-- executables that the user might invoke are installed). This can be overridden
++-- at runtime using the environment variable {{ manglePkgName packageName }}_bindir.
 +getBinDir     :: IO FilePath
  getBinDir     = getPrefixDirRel $ {{ bindir }}
++-- |The location of the directory specified by Cabal's @--libdir@ option (where
++-- object libraries are installed). This can be overridden at runtime using the
++-- environment variable {{ manglePkgName packageName }}_libdir.
 +getLibDir     :: IO FilePath
  getLibDir     = {{ libdir }}
++-- |The location of the directory specified by Cabal's @--dynlibdir@ option
++-- (where dynamic libraries are installed). This can be overridden at runtime
++-- using the environment variable {{ manglePkgName packageName }}_dynlibdir.
 +getDynLibDir  :: IO FilePath
  getDynLibDir  = {{ dynlibdir }}
++-- |The location of the directory specified by Cabal's @--datadir@ option (where
++-- architecture-independent data files are installed). This can be overridden at
++-- runtime using the environment variable {{ manglePkgName packageName }}_datadir.
 +getDataDir    :: IO FilePath
  getDataDir    = catchIO (getEnv "{{ manglePkgName packageName }}_datadir")    (\_ -> {{ datadir }})
++-- |The location of the directory specified by Cabal's @--libexedir@ option
++-- (where executables that are not expected to be invoked directly by the user
++-- are installed). This can be overridden at runtime using the environment
++-- variable {{ manglePkgName packageName }}_libexedir.
 +getLibexecDir :: IO FilePath
  getLibexecDir = {{ libexecdir }}
++-- |The location of the directory specified by Cabal's @--sysconfdir@ option
++-- (where configuration files are installed). This can be overridden at runtime
++-- using the environment variable {{ manglePkgName packageName }}_sysconfdir.
 +getSysconfDir :: IO FilePath
  getSysconfDir = {{ sysconfdir }}
  
```
