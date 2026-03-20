From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell: Introduce `dev` output for libraries
Date: Fri, 20 Mar 2026 16:19:34 +0000
Message-ID: <501668.patch.0b92c5c46a3f@nixpkgs.nixlore.dev>
In-Reply-To: <501668@nixpkgs.nixlore.dev>
References: <501668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501668/commits/0b92c5c46a3f13b0e8382310690407ba4d8b19c9
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the package db into the default output has a few downsides.

Since it  references every other build output, such as the shared and
static library dirs, the haddock docs and the data files, all of this is
also part of the runtime dependency closure.

Building a dynamically linked Haskell program that depends on some
Haskell libraries, pulls in all of their outputs which will be installed
on the system.

When building a Docker image using the dockerTools, you easily end up
with layers comprising 10 GiB and more.
---
 pkgs/development/haskell-modules/generic-builder.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 955c0a438184..298bdc371ce9 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -637,6 +637,7 @@ lib.fix (
       outputs = [
         "out"
       ]
+      ++ (optional isLibrary "dev")
       ++ (optional enableSeparateDataOutput "data")
       ++ (optional enableSeparateDocOutput "doc")
       ++ (optional enableSeparateBinOutput "bin")
@@ -888,8 +889,9 @@ lib.fix (
           # just the target specified; "install" will error here, since not all targets have been built.
           else
             ''
+              mkdir -p $out
               ${setupCommand} copy ${buildTarget}
-              local packageConfDir="$out/${ghcLibdir}/package.conf.d"
+              local packageConfDir="$dev/${ghcLibdir}/package.conf.d"
               local packageConfFile="$packageConfDir/${pname}-${version}.conf"
               mkdir -p "$packageConfDir"
               ${setupCommand} register --gen-pkg-config=$packageConfFile
@@ -918,10 +920,9 @@ lib.fix (
             cp -r dist/build/$exe/$exe.jsexe ${binDir}
           done
         ''}
-
         ${optionalString enableSeparateDocOutput ''
           for x in ${docdir "$doc"}"/html/src/"*.html; do
-            remove-references-to -t $out $x
+            remove-references-to -t $out ${optionalString isLibrary "-t $dev"} $x
           done
           mkdir -p $doc
         ''}
