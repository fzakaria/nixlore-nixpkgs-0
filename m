From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] netbsd: 9.2 -> 11.0, fetching the release source sets over HTTP
Date: Tue, 13 Oct 2026 18:40:38 +0000
Message-ID: <573715.patch.f18569de77ea@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715/commits/f18569de77eaea9afcbd5f8da2c463dc946ca376
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest major release. 10 is skipped: it is no longer the
newest, and an older tree is less likely to build with the compilers we
use, such as GCC 16.

Note that this commit just updates the source code, and doesn't unbreak
the packages. NetBSD in Nixpkgs was already rather bitrotten, so this
isn't a regresion TODO CHECK. The fixes 11.0 needs follow in separate
commits.

The source now comes from the release's source sets rather than a
`fetchcvs` export of `src`, which takes on the order of ten hours; the
sets download in about a minute. Their hashes are taken from the `SHA512`
file NetBSD publishes beside them. Only `src`, `syssrc` and `sharesrc` are
fetched, since nothing here builds the imported GNU tools (`gnusrc`) or
X11 (`xsrc`).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/bsd/netbsd/default.nix     |  2 +-
 pkgs/os-specific/bsd/netbsd/pkgs/source.nix | 53 ++++++++++++++++++---
 2 files changed, 47 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 992cab85cfc3..213ec81a7a3c 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -21,7 +21,7 @@ makeScopeWithSplicing' {
       directory = ./pkgs;
     }
     // {
-      version = "9.2";
+      version = "11.0";
 
       defaultMakeFlags = [
         "MKSOFTFLOAT=${
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/source.nix b/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
index 47f200090ca4..f94279a1f49e 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
@@ -1,12 +1,51 @@
 {
   lib,
-  fetchcvs,
+  fetchurl,
+  runCommand,
   version,
 }:
 
-fetchcvs {
-  cvsRoot = ":pserver:anoncvs@anoncvs.NetBSD.org:/cvsroot";
-  module = "src";
-  tag = "netbsd-${lib.replaceStrings [ "." ] [ "-" ] version}-RELEASE";
-  hash = "sha256-+onT/ajWayaKALucaZBqoiEkvBBI400Fs2OCtMf/bYU=";
-}
+let
+  # NetBSD ships each release's source as a handful of "sets": gzipped tars that
+  # all unpack into `usr/src`. We take three of them:
+  #
+  #   src       everything outside `sys`, `share` and the imported GNU/X11 trees
+  #   syssrc    the kernel -- `sys`, and the per-arch `conf` directories
+  #   sharesrc  `share`, which carries `share/mk`, i.e. the build system itself
+  #
+  # `gnusrc` (the imported gcc/binutils) and `xsrc` (X11) are deliberately left
+  # out. Nothing in this package set builds either, and together they are a
+  # further ~450MB of download.
+  #
+  # These hashes are transcribed from the `SHA512` file NetBSD publishes beside
+  # the sets, so the pin is to upstream's own checksums rather than to a digest
+  # we generated ourselves:
+  #
+  #   https://cdn.NetBSD.org/pub/NetBSD/NetBSD-11.0/source/sets/SHA512
+  #
+  # That file lists them in hex; `nix hash convert --to base16 <hash>` turns
+  # the ones below into the same form for comparison.
+  fetchSet =
+    name: hash:
+    fetchurl {
+      url = "https://cdn.NetBSD.org/pub/NetBSD/NetBSD-${version}/source/sets/${name}.tgz";
+      inherit hash;
+    };
+
+  sets = [
+    (fetchSet "src" "sha512-maj5YgIpDOID2YOWMF864eOLSWY7EhBEfLgtBe4XF5aa22EB2rXwYFDp75gb1u+3mK4bLo5/AHm6VIbaTKgvzA==")
+    (fetchSet "syssrc" "sha512-MY1FHsyDdJYH1USBmMAmY+pfC39Mx0+1ZXR/hu6te2a1gJo33u4hncbdsuXuMy0cu5TBpOnbY2IMOr11hvswVw==")
+    (fetchSet "sharesrc" "sha512-XmfISWLoBl8LiIuz2PXWwUCgCHGh+XxXrCQz4nKwyauxwUi1UVmVyXQ5D3t12S5jR0EvRw3iOohX8ypiu08Azw==")
+  ];
+in
+
+# Every set is rooted at `usr/src`; strip that so the result has `lib`, `sys`,
+# `share` and friends directly at the top, which is the layout the rest of this
+# package set indexes into. `CVS` bookkeeping directories are an artifact of
+# how the sets are cut and are of no use to us.
+runCommand "netbsd-source-${version}" { } ''
+  mkdir -p "$out"
+  for set in ${lib.escapeShellArgs sets}; do
+    tar -xzf "$set" -C "$out" --strip-components=2 --exclude CVS usr/src
+  done
+''
