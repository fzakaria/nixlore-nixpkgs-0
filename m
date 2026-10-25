From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nim-unwrapped: drop support for pcre
Date: Sun, 25 Oct 2026 17:02:46 +0000
Message-ID: <578899.patch.f69556637313@nixpkgs.nixlore.dev>
In-Reply-To: <578899@nixpkgs.nixlore.dev>
References: <578899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578899/commits/f69556637313140c42ee45a35d8d50260f2cc682
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-unwrapped/nimgrep.patch | 15 +++++++++++++++
 pkgs/by-name/ni/nim-unwrapped/package.nix   |  9 ++++++---
 pkgs/by-name/ni/nim-unwrapped/pcre.patch    | 10 ++++++++++
 pkgs/by-name/ni/nim/package.nix             |  3 ---
 4 files changed, 31 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ni/nim-unwrapped/nimgrep.patch
 create mode 100644 pkgs/by-name/ni/nim-unwrapped/pcre.patch

diff --git a/pkgs/by-name/ni/nim-unwrapped/nimgrep.patch b/pkgs/by-name/ni/nim-unwrapped/nimgrep.patch
new file mode 100644
index 000000000000..5d4e45f70a81
--- /dev/null
+++ b/pkgs/by-name/ni/nim-unwrapped/nimgrep.patch
@@ -0,0 +1,15 @@
+diff --git a/koch.nim b/koch.nim
+index 4666d40db..3e9148d40 100644
+--- a/koch.nim
++++ b/koch.nim
+@@ -242,8 +242,8 @@ proc buildTool(toolname, args: string) =
+ 
+ proc buildTools(args: string = "") =
+   bundleNimsuggest(args)
+-  nimCompileFold("Compile nimgrep", "tools/nimgrep.nim",
+-                 options = "-d:release " & args)
++  # nimCompileFold("Compile nimgrep", "tools/nimgrep.nim",
++  #                options = "-d:release " & args)
+   when defined(windows): buildVccTool(args)
+   bundleNimpretty(args)
+   nimCompileFold("Compile testament", "testament/testament.nim", options = "-d:release " & args)
diff --git a/pkgs/by-name/ni/nim-unwrapped/package.nix b/pkgs/by-name/ni/nim-unwrapped/package.nix
index d91e13d26601..2ccc7547b001 100644
--- a/pkgs/by-name/ni/nim-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped/package.nix
@@ -6,10 +6,8 @@
   fetchurl,
   boehmgc,
   openssl,
-  pcre,
   readline,
   sqlite,
-  darwin,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nim-unwrapped";
@@ -24,7 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boehmgc
     openssl
-    pcre
     readline
     sqlite
   ];
@@ -41,6 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     ./openssl.patch
     # dlopen is widely used by Python, Ruby, Perl, ... what you're really telling me here is that your OS is fundamentally broken. That might be news for you, but it isn't for me.
+
+    ./pcre.patch
+    # pcre v1 is no longer supported by nixos
+
+    ./nimgrep.patch
+    # nimgrep depends on pcre
   ];
 
   configurePhase =
diff --git a/pkgs/by-name/ni/nim-unwrapped/pcre.patch b/pkgs/by-name/ni/nim-unwrapped/pcre.patch
new file mode 100644
index 000000000000..daefe26490ed
--- /dev/null
+++ b/pkgs/by-name/ni/nim-unwrapped/pcre.patch
@@ -0,0 +1,10 @@
+diff --git a/lib/wrappers/pcre.nim b/lib/wrappers/pcre.nim
+index 9144f6784..acd2c1f42 100644
+--- a/lib/wrappers/pcre.nim
++++ b/lib/wrappers/pcre.nim
+@@ -1,3 +1,5 @@
++when not defined(usePcre):
++  {.fatal: "Nixpkgs no longer supports pcre v1. You must either provide it yourself and enable std/pcre with -d:usePcre or use a third-party regex implementation".}
+ #
+ #
+ #            Nim's Runtime Library
diff --git a/pkgs/by-name/ni/nim/package.nix b/pkgs/by-name/ni/nim/package.nix
index 38e8dcc47f20..da29f3b7ffce 100644
--- a/pkgs/by-name/ni/nim/package.nix
+++ b/pkgs/by-name/ni/nim/package.nix
@@ -4,10 +4,8 @@
   lib,
   stdenv,
   buildPackages,
-  darwin,
   makeWrapper,
   openssl,
-  pcre,
   nim-unwrapped ? buildPackages.nim-unwrapped,
 }:
 
@@ -93,7 +91,6 @@ let
         "--prefix LD_LIBRARY_PATH : ${
           lib.makeLibraryPath [
             openssl
-            pcre
           ]
         }"
         # These libraries may be referred to by the standard library.
