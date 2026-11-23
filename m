From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: use proper flag to disable install banner
Date: Mon, 23 Nov 2026 01:46:08 +0000
Message-ID: <591935.patch.9d7461956ae4@nixpkgs.nixlore.dev>
In-Reply-To: <591935@nixpkgs.nixlore.dev>
References: <591935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591935/commits/9d7461956ae48ba1d0daaf6c3e402f84c52da360
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variable appears to have been set just to avoid installation
instructions being printed[1] (note the appearance in `banner()`).
Just disable it instead. No change in CA output for native build;
cross build does change but diffoscope shows it as only in the build ID.

[1]: https://github.com/golang/go/blob/cfc710a1e6779be2e2c0b9650031913d20877117/src/cmd/dist/build.go#L1439
---
 pkgs/development/compilers/go/generic.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index e50fae2fa9f9..46dd1b2b4279 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -119,8 +119,6 @@ lib.extendMkDerivation {
           export GO_LDSO=$(cat $NIX_CC/nix-support/dynamic-linker)
         fi
 
-        export PATH=$(pwd)/bin:$PATH
-
         ${lib.optionalString isCross ''
           # "Command line to run to compile C code for GOHOSTARCH."
           # Go's "host" is our buildPlatform.
@@ -129,7 +127,7 @@ lib.extendMkDerivation {
         ulimit -a
 
         pushd src
-        ./make.bash
+        ./make.bash -no-banner
         popd
         runHook postBuild
       '';
