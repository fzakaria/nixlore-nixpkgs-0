From: "Albert Larsan" <albertlarsan@albertlarsan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oama: 0.20.2 -> 0.22.0
Date: Fri, 11 Sep 2026 08:25:08 +0000
Message-ID: <562209.patch.6c1b43b76a39@nixpkgs.nixlore.dev>
In-Reply-To: <562209@nixpkgs.nixlore.dev>
References: <562209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562209/commits/6c1b43b76a39395b2622240f73f31f575e6817a1
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oama/generated-package.nix | 10 ++--
 pkgs/by-name/oa/oama/no-githash.patch      | 54 ++++++++++++++++++++++
 pkgs/by-name/oa/oama/package.nix           |  4 ++
 pkgs/by-name/oa/oama/update.sh             |  9 ++--
 4 files changed, 69 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/oa/oama/no-githash.patch

diff --git a/pkgs/by-name/oa/oama/generated-package.nix b/pkgs/by-name/oa/oama/generated-package.nix
index 046adf971b9a..ba99217368fb 100644
--- a/pkgs/by-name/oa/oama/generated-package.nix
+++ b/pkgs/by-name/oa/oama/generated-package.nix
@@ -34,12 +34,12 @@
 }:
 mkDerivation {
   pname = "oama";
-  version = "0.20.2";
+  version = "0.22.0";
   src = fetchgit {
     url = "https://github.com/pdobsan/oama.git";
-    sha256 = "1zr2a77b3azdqyk6hzchhg573gwwb5h0d7x382srggm25lp3isk9";
-    rev = "bbe5a6d9f87659c8a24b6515694acf1b522a396b";
-    fetchSubmodules = true;
+    sha256 = "1lasr8psfsgc43in6lgaf7byvmdvanhg7idxijz504z6ga7v0pnj";
+    rev = "e419ef10ca4feacf4818c5cd9bd5e617f7ee2ee7";
+    fetchSubmodules = false;
   };
   isLibrary = true;
   isExecutable = true;
@@ -101,6 +101,6 @@ mkDerivation {
     warp
     yaml
   ];
-  license = lib.licenses.bsd3;
+  license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
   mainProgram = "oama";
 }
diff --git a/pkgs/by-name/oa/oama/no-githash.patch b/pkgs/by-name/oa/oama/no-githash.patch
new file mode 100644
index 000000000000..6817a0fec486
--- /dev/null
+++ b/pkgs/by-name/oa/oama/no-githash.patch
@@ -0,0 +1,54 @@
+--- a/lib/OAMa/CommandLine.hs
++++ b/lib/OAMa/CommandLine.hs
+@@ -10,31 +10,11 @@
+   versionInfo,
+ ) where
+ 
+-import Data.Time.Clock.POSIX qualified as TCP
+-import Data.Time.Format qualified as TF
+ import Data.Version (showVersion)
+ import Data.Yaml qualified as Yaml
+ import GHC.Generics
+-import GitHash
+ import Options.Applicative
+ import Paths_oama (version)
+-import Text.Printf
+-
+-gi :: GitInfo
+-gi = $$tGitInfoCwd
+-
+-_GIT_STATUS_INFO :: String
+-_GIT_STATUS_INFO =
+-  printf
+-    "%s %04d.%s%s"
+-    ( TF.formatTime
+-        TF.defaultTimeLocale
+-        "%Y-%m-%d"
+-        (TCP.posixSecondsToUTCTime (fromIntegral (giCommitTime gi)))
+-    )
+-    (giCommitCount gi)
+-    (take 8 (giHash gi))
+-    (if giDirty gi then " dirty" else "")
+ 
+ data Opts = Opts
+   { optConfig :: !String,
+@@ -65,7 +45,7 @@
+     )
+ 
+ versionInfo :: String
+-versionInfo = showVersion version <> printf " - %s" _GIT_STATUS_INFO
++versionInfo = showVersion version
+ 
+ versionOption :: Parser (a -> a)
+ versionOption = do
+--- a/oama.cabal
++++ b/oama.cabal
+@@ -28,7 +28,6 @@
+     containers,
+     cryptohash-sha256,
+     directory,
+-    githash,
+     hsyslog,
+     http-conduit,
+     http-types,
+
diff --git a/pkgs/by-name/oa/oama/package.nix b/pkgs/by-name/oa/oama/package.nix
index 7f698d083459..04ff98d32e7e 100644
--- a/pkgs/by-name/oa/oama/package.nix
+++ b/pkgs/by-name/oa/oama/package.nix
@@ -16,6 +16,10 @@ let
     description = "OAuth credential MAnager";
     homepage = "https://github.com/pdobsan/oama";
 
+    patches = [
+      ./no-githash.patch
+    ];
+
     passthru.updateScript = ./update.sh;
 
     buildDepends = [
diff --git a/pkgs/by-name/oa/oama/update.sh b/pkgs/by-name/oa/oama/update.sh
index 6d4f581b99ee..f9ee2a999d7e 100755
--- a/pkgs/by-name/oa/oama/update.sh
+++ b/pkgs/by-name/oa/oama/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p haskell.packages.ghc910.cabal2nix nix-prefetch-git curl jq
+#!nix-shell -i bash -p haskell.packages.ghc912.cabal2nix nix-prefetch-git curl jq nixfmt
 
 set -euo pipefail
 
@@ -11,12 +11,15 @@ latest_version="$(curl --silent https://api.github.com/repos/pdobsan/oama/releas
 echo "Updating oama to version ${latest_version}."
 echo "Running cabal2nix and outputting to ${derivation_file}..."
 
-cat > "${derivation_file}" << EOF
+cat > "${derivation_file}.tmp.nix" << EOF
 # This file has been autogenerate with cabal2nix.
 # Update via ./update.sh
 EOF
 
-cabal2nix --revision "${latest_version}" https://github.com/pdobsan/oama.git >> "${derivation_file}"
+cabal2nix --dont-fetch-submodules --revision "${latest_version}" https://github.com/pdobsan/oama.git >> "${derivation_file}.tmp.nix"
+nixfmt "${derivation_file}.tmp.nix"
+grep -v githash "${derivation_file}.tmp.nix" > "${derivation_file}"
 nixfmt "${derivation_file}"
+rm "${derivation_file}.tmp.nix"
 
 echo "Finished."
