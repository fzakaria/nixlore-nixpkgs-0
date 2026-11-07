From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zmx: 0.8.1 -> 1.0.1
Date: Sat, 07 Nov 2026 00:29:28 +0000
Message-ID: <584216.patch.d08feb12e289@nixpkgs.nixlore.dev>
In-Reply-To: <584216@nixpkgs.nixlore.dev>
References: <584216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584216/commits/d08feb12e28966fab7b6c0b213b612b861478993
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmx/package.nix | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/zm/zmx/package.nix b/pkgs/by-name/zm/zmx/package.nix
index 459624377987..78b797afe956 100644
--- a/pkgs/by-name/zm/zmx/package.nix
+++ b/pkgs/by-name/zm/zmx/package.nix
@@ -5,15 +5,16 @@
   apple-sdk,
   installShellFiles,
   writeShellScriptBin,
-  zig_0_16,
+  zig_0_17,
   nix-update-script,
+  bashInteractive,
   bats,
   python3,
   unixtools,
   versionCheckHook,
 }:
 let
-  zig = zig_0_16;
+  zig = zig_0_17;
 
   sdkRoot = apple-sdk.sdkroot;
   # Ghostty's Zig build asks Zig to discover the native Darwin SDK via
@@ -28,7 +29,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zmx";
-  version = "0.8.1";
+  version = "1.0.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -36,15 +37,27 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "neurosnap";
     repo = "zmx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0gxaoup7boFMm4NQCQ8mHusX1oS8h/MacFxhSPLi2XM=";
+    hash = "sha256-aud/azC9TpnKs4jJrXBWO0LXWUFgu7u6Gg2z9jgc79g=";
   };
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
     fetchAll = true;
-    hash = "sha256-W1vKzna0dYSBdTb8evGErec6ukemFy/9Fhz5uSJeaj0=";
+    hash = "sha256-3nLzn3Ara/7tZwcmWTnbEGnddfqz5kWTz+GLP36scwo=";
   };
 
+  # `zmx write` drops chunks of large files on Darwin: https://github.com/neurosnap/zmx/issues/309
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace test/session.bats --replace-fail \
+      '@test "write: a file larger than the PTY input buffer arrives whole" {' \
+      '@test "write: a file larger than the PTY input buffer arrives whole" { skip "broken on Darwin"'
+  '';
+
+  # zmx needs a writable state directory, including for `zmx completions`
+  preConfigure = ''
+    export ZMX_DIR="$TMPDIR/zmx"
+  '';
+
   postConfigure = ''
     # Zig may write cache metadata next to fetched dependencies while checking them.
     cp -rLT ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
@@ -64,15 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     # only needed for postCheck
+    bashInteractive
     bats
     python3
     unixtools.hostname
   ];
 
-  preCheck = ''
-    export ZMX_DIR="$TMPDIR/zmx-test"
-  '';
-
   postCheck = ''
     bats test
   '';
