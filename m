From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-coreutils: 0.1.0 -> 0.2.0
Date: Sat, 06 Sep 2025 14:16:16 +0000
Message-ID: <440679.patch.6fda2706ff41@nixpkgs.nixlore.dev>
In-Reply-To: <440679@nixpkgs.nixlore.dev>
References: <440679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440679/commits/6fda2706ff416aca9ec03411daf0a281dbb84dc4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uutils/coreutils/compare/0.1.0...0.2.0

Changelog: https://github.com/uutils/coreutils/releases/tag/0.2.0
---
 pkgs/by-name/uu/uutils-coreutils/package.nix      |  6 +++---
 .../uutils-coreutils/selinux_no_auto_detect.diff  | 15 +++++++--------
 2 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index fc4ba2a25c2b..4dc9c368ae18 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -21,19 +21,19 @@ assert selinuxSupport -> lib.meta.availableOn stdenv.hostPlatform libselinux;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uutils-coreutils";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "coreutils";
     tag = finalAttrs.version;
-    hash = "sha256-nKKjc6Bui7k50SR7BY09dRGt3Za1Ch/E+3KiCO5KtOg=";
+    hash = "sha256-jxjg2RIZaemA6jgfdE1KX8G6c/NWumecoJMFx7dspz8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     name = "uutils-coreutils-${finalAttrs.version}";
-    hash = "sha256-PTIypl9uqFkp6GrF7Pp40AItbWFlXT2V2x/C8L2J8S0=";
+    hash = "sha256-SFuAWzmYd1N7czUyC/7CYrCObYfoKrC5oORFxXtbwhE=";
   };
 
   patches = [
diff --git a/pkgs/by-name/uu/uutils-coreutils/selinux_no_auto_detect.diff b/pkgs/by-name/uu/uutils-coreutils/selinux_no_auto_detect.diff
index 1ee8a0550bf9..1d76fbb412bf 100644
--- a/pkgs/by-name/uu/uutils-coreutils/selinux_no_auto_detect.diff
+++ b/pkgs/by-name/uu/uutils-coreutils/selinux_no_auto_detect.diff
@@ -1,12 +1,11 @@
 diff --git a/GNUmakefile b/GNUmakefile
-index f46126a82..44be8f13b 100644
+index 20dc731d3..400e5b84f 100644
 --- a/GNUmakefile
 +++ b/GNUmakefile
-@@ -57,20 +57,6 @@ TOYBOX_ROOT := $(BASEDIR)/tmp
- TOYBOX_VER  := 0.8.12
- TOYBOX_SRC  := $(TOYBOX_ROOT)/toybox-$(TOYBOX_VER)
+@@ -69,19 +69,6 @@ TOYBOX_SRC  := $(TOYBOX_ROOT)/toybox-$(TOYBOX_VER)
+ #------------------------------------------------------------------------
+ OS ?= $(shell uname -s)
  
--
 -ifdef SELINUX_ENABLED
 -	override SELINUX_ENABLED := 0
 -# Now check if we should enable it (only on non-Windows)
@@ -23,7 +22,7 @@ index f46126a82..44be8f13b 100644
  # Possible programs
  PROGS       := \
  	base32 \
-@@ -181,8 +167,10 @@ SELINUX_PROGS := \
+@@ -200,8 +187,10 @@ endif
  
  ifneq ($(OS),Windows_NT)
  	PROGS := $(PROGS) $(UNIX_PROGS)
@@ -32,6 +31,6 @@ index f46126a82..44be8f13b 100644
 -	PROGS := $(PROGS) $(SELINUX_PROGS)
 +		PROGS := $(PROGS) $(SELINUX_PROGS)
 +	endif
+ # Always use external libstdbuf when building with make (Unix only)
+ 	CARGOFLAGS += --features feat_external_libstdbuf
  endif
- 
- UTILS ?= $(PROGS)
