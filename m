From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost192: init at 1.92.0
Date: Sun, 04 Oct 2026 19:49:16 +0000
Message-ID: <570254.patch.ef4730e33981@nixpkgs.nixlore.dev>
In-Reply-To: <570254@nixpkgs.nixlore.dev>
References: <570254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570254/commits/ef4730e33981bef15d3cff4ba69eeb8464dbb1b5
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tighten the upper bound of the context-coroutine backport patch
in generic.nix to < 1.92.0, since that fix now ships natively in
1.92.0 and the old range caused a "patch already applied" failure.

Verified openroad and librelane build and pass their test suites
against this version (see the follow-up PR bumping the default boost).

Assisted-by: Claude Code (claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/development/libraries/boost/1.92.nix    | 25 ++++++++++++++++++++
 pkgs/development/libraries/boost/default.nix |  1 +
 pkgs/development/libraries/boost/generic.nix |  3 ++-
 pkgs/top-level/all-packages.nix              |  1 +
 4 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/boost/1.92.nix

diff --git a/pkgs/development/libraries/boost/1.92.nix b/pkgs/development/libraries/boost/1.92.nix
new file mode 100644
index 000000000000..a5a2f6cfa9f9
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.92.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  callPackage,
+  fetchurl,
+  ...
+}@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    version = "1.92.0";
+
+    src =
+      let
+        underVersion = lib.replaceString "." "_" version;
+      in
+      fetchurl {
+        urls = [
+          "https://archives.boost.io/release/${version}/source/boost_${underVersion}.tar.bz2"
+        ];
+        # SHA256 from https://www.boost.org/releases/1.92.0/
+        sha256 = "5c1d40cb8e19adbf740a4ec2da35b3e58f3f5804b1dce44deb53df72193cbc6c";
+      };
+  }
+)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index c9eb8ec98b63..a1125aa67db5 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -32,4 +32,5 @@ in
   boost189 = makeBoost ./1.89.nix;
   boost190 = makeBoost ./1.90.nix;
   boost191 = makeBoost ./1.91.nix;
+  boost192 = makeBoost ./1.92.nix;
 }
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 2c43d778f60f..925d9e6bffbd 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -208,8 +208,9 @@ stdenv.mkDerivation {
     # Backports https://github.com/boostorg/context/pull/337 which fixes a regression that breaks
     # std::uncaught_exceptions for abandoned coroutines under libstdc++ and fcontext implementation.
     # This bug also caused subtle breakage in Nix. See https://github.com/NixOS/nix/issues/16174.
+    # Already fixed upstream as of 1.92.0, so the backport no longer applies there.
     ++
-      lib.optional (lib.versionAtLeast version "1.88.0" && lib.versionOlder version "1.93.0")
+      lib.optional (lib.versionAtLeast version "1.88.0" && lib.versionOlder version "1.92.0")
         (fetchpatch {
           url = "https://github.com/boostorg/context/commit/5883212311535a0046031d74d1568ae173c1e35b.patch";
           relative = "include";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 374dc64972dd..be4cf9f56fa2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5380,6 +5380,7 @@ with pkgs;
     boost189
     boost190
     boost191
+    boost192
     ;
 
   boost = boost191;
