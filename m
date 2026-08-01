From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: test installed binaries
Date: Sat, 01 Aug 2026 04:14:19 +0000
Message-ID: <547963.patch.ee56b1a3dd16@nixpkgs.nixlore.dev>
In-Reply-To: <547963@nixpkgs.nixlore.dev>
References: <547963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547963/commits/ee56b1a3dd16913747eb7dc4ba1ceeb6303b3c93
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In staging merges, we experience flaky man-db test failures. When it
happens, a batch of uninstalled `man` binary calls crash with exit
status 139. A build restart usually helps.

These tests were previously disabled for darwin in staging-25.11:
1551a606a7030a90d9681e00f997dfe4c62a9ced (For some reason it was only
done in 25.11, which is why the failures are back.) The current failure
only reports exit status 139, but that patch documented apparently
similar failures with:

```
XprotectService: [com.apple.xprotect:xprotect] File
$buildDir/$name/src/.libs/mandb failed on loadCmd
$out/lib/man-db/libmandb-$version.dylib (loadCmd resolved to: (path not
found), bundleURL: (null))
```

The path does not exist because `check` target runs before installPhase.

There is some evidence that libtool has issues with recent Darwin
versions with uninstalled binaries, e.g.:

https://lists.gnu.org/archive/html/libtool/2020-09/msg00002.html

This is *probably* a deficiency in libtool and how it interacts with
latest MacOS versions. Regardless, we can avoid the whole "uninstalled
binaries" scenario by running the same test suite post-install: man-db
`make check` target supports a flag for just that.

Note: I was not able to reproduce the crash myself, nor I had a chance
to see .ips reports from when this happens, so this patch is solely
based on a hypothesis that is yet to be proved.

Note: an older Apple technote documents the same `failed on loadCmd`
diagnostic but in different context (app bundles):
https://developer.apple.com/library/archive/technotes/tn2206/_index.html

Assisted-by: Codex gpt-5.6-sol xhigh
---
 pkgs/by-name/ma/man-db/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 0277e5e7e043..b4de65034ab0 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     groff
     libiconv'
   ]; # (Yes, 'groff' is both native and build input)
-  nativeCheckInputs = [ libiconv' ]; # for 'iconv' binary; make very sure it matches buildinput libiconv
+  nativeInstallCheckInputs = [ libiconv' ]; # for 'iconv' binary; make very sure it matches buildinput libiconv
 
   patches = [
     ./systemwide-man-db-conf.patch
@@ -128,9 +128,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doCheck =
-    !stdenv.hostPlatform.isMusl # iconv binary
-  ;
+  # XProtect may reject uninstalled libtool binaries on Darwin, so we run tests
+  # from $out. Linux doesn't *have* to do it, but it makes sense to test
+  # installed binaries anyway.
+  doInstallCheck = !stdenv.hostPlatform.isMusl; # no iconv binary
+  installCheckTarget = "check";
+  installCheckFlags = [ "MAN_TEST_INSTALLED=1" ];
+  preInstallCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
 
   passthru = {
     tests = {
