From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oama: 0.20.2 -> 0.22.0
Date: Thu, 22 Jan 2026 04:13:36 +0000
Message-ID: <482536.patch.e54e8ea1501c@nixpkgs.nixlore.dev>
In-Reply-To: <482536@nixpkgs.nixlore.dev>
References: <482536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482536/commits/e54e8ea1501c9ab6637323a68af6c0684b52f830
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oama/generated-package.nix |  9 +++--
 pkgs/by-name/oa/oama/no-githash.patch      | 43 ++++++++++++++++++++++
 pkgs/by-name/oa/oama/package.nix           |  4 ++
 3 files changed, 53 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/oa/oama/no-githash.patch

diff --git a/pkgs/by-name/oa/oama/generated-package.nix b/pkgs/by-name/oa/oama/generated-package.nix
index 046adf971b9a..21372fb2d297 100644
--- a/pkgs/by-name/oa/oama/generated-package.nix
+++ b/pkgs/by-name/oa/oama/generated-package.nix
@@ -10,6 +10,7 @@
   cryptohash-sha256,
   directory,
   fetchgit,
+  githash,
   hsyslog,
   http-conduit,
   http-types,
@@ -34,11 +35,11 @@
 }:
 mkDerivation {
   pname = "oama";
-  version = "0.20.2";
+  version = "0.22.0";
   src = fetchgit {
     url = "https://github.com/pdobsan/oama.git";
-    sha256 = "1zr2a77b3azdqyk6hzchhg573gwwb5h0d7x382srggm25lp3isk9";
-    rev = "bbe5a6d9f87659c8a24b6515694acf1b522a396b";
+    sha256 = "1lasr8psfsgc43in6lgaf7byvmdvanhg7idxijz504z6ga7v0pnj";
+    rev = "e419ef10ca4feacf4818c5cd9bd5e617f7ee2ee7";
     fetchSubmodules = true;
   };
   isLibrary = true;
@@ -51,6 +52,7 @@ mkDerivation {
     containers
     cryptohash-sha256
     directory
+    githash
     hsyslog
     http-conduit
     http-types
@@ -80,6 +82,7 @@ mkDerivation {
     containers
     cryptohash-sha256
     directory
+    githash
     hsyslog
     http-conduit
     http-types
diff --git a/pkgs/by-name/oa/oama/no-githash.patch b/pkgs/by-name/oa/oama/no-githash.patch
new file mode 100644
index 000000000000..77f76bcec6fc
--- /dev/null
+++ b/pkgs/by-name/oa/oama/no-githash.patch
@@ -0,0 +1,43 @@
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
