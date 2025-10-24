From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-coreutils: 0.2.2 -> 0.3.0
Date: Fri, 24 Oct 2025 22:50:34 +0000
Message-ID: <455390.patch.1af8f7cdda42@nixpkgs.nixlore.dev>
In-Reply-To: <455390@nixpkgs.nixlore.dev>
References: <455390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455390/commits/1af8f7cdda42a8e82f9cca8e8197d7e563edc5dc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uutils/coreutils/compare/0.2.2...0.3.0

Changelog: https://github.com/uutils/coreutils/releases/tag/0.3.0
---
 pkgs/by-name/uu/uutils-coreutils/package.nix     |  6 +++---
 .../uutils-coreutils/selinux_no_auto_detect.diff | 16 ++++++++--------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index dfa3b0e8f117..1b1c2bf067df 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -21,19 +21,19 @@ assert selinuxSupport -> lib.meta.availableOn stdenv.hostPlatform libselinux;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uutils-coreutils";
-  version = "0.2.2";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "coreutils";
     tag = finalAttrs.version;
-    hash = "sha256-VcwdCi40Tm8J3t0qFSFGvRwW6B5cCDj1wm+H3i20axo=";
+    hash = "sha256-qvHNV3oy89CVR4LtrxFQJpev3yhHXy2Fh5PTik7Eo8g=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     name = "uutils-coreutils-${finalAttrs.version}";
-    hash = "sha256-/QNOrfqdMviOVP1Fzorc6RAsgLDSKtg/MXfXJEzxwMc=";
+    hash = "sha256-yJHp8FCk7W6EDhO/MLrhui50RHW4GOwPQnQmfkdkWd8=";
   };
 
   patches = [
diff --git a/pkgs/by-name/uu/uutils-coreutils/selinux_no_auto_detect.diff b/pkgs/by-name/uu/uutils-coreutils/selinux_no_auto_detect.diff
index 1d76fbb412bf..5257c07d8756 100644
--- a/pkgs/by-name/uu/uutils-coreutils/selinux_no_auto_detect.diff
+++ b/pkgs/by-name/uu/uutils-coreutils/selinux_no_auto_detect.diff
@@ -1,10 +1,10 @@
 diff --git a/GNUmakefile b/GNUmakefile
-index 20dc731d3..400e5b84f 100644
+index e4bc5f435..b677d119c 100644
 --- a/GNUmakefile
 +++ b/GNUmakefile
-@@ -69,19 +69,6 @@ TOYBOX_SRC  := $(TOYBOX_ROOT)/toybox-$(TOYBOX_VER)
- #------------------------------------------------------------------------
- OS ?= $(shell uname -s)
+@@ -76,19 +76,6 @@ ifeq ($(OS),Windows_NT)
+ endif
+ LN ?= ln -sf
  
 -ifdef SELINUX_ENABLED
 -	override SELINUX_ENABLED := 0
@@ -21,8 +21,8 @@ index 20dc731d3..400e5b84f 100644
 -
  # Possible programs
  PROGS       := \
- 	base32 \
-@@ -200,8 +187,10 @@ endif
+ 	arch \
+@@ -224,8 +211,10 @@ endif
  
  ifneq ($(OS),Windows_NT)
  	PROGS := $(PROGS) $(UNIX_PROGS)
@@ -31,6 +31,6 @@ index 20dc731d3..400e5b84f 100644
 -	PROGS := $(PROGS) $(SELINUX_PROGS)
 +		PROGS := $(PROGS) $(SELINUX_PROGS)
 +	endif
- # Always use external libstdbuf when building with make (Unix only)
- 	CARGOFLAGS += --features feat_external_libstdbuf
  endif
+ 
+ UTILS ?= $(filter-out $(SKIP_UTILS),$(PROGS))
