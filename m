From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: remove references to nodejs source
Date: Wed, 25 Mar 2026 03:17:33 +0000
Message-ID: <503029.c4122846246@nixpkgs.nixlore.dev>
In-Reply-To: <503029@nixpkgs.nixlore.dev>
References: <503029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503029#issuecomment-4122846246
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pyrox0 Thanks for checking!
I tried changing the nodejs version to slim as follows, but it did not build.
If it is possible to change the nodejs variant, it may be better to have that in a different PR.
```diff
diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 9250dea179f6..2a8044709f5c 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -14,12 +14,15 @@
   libsecret,
   nix-update-script,
   versionCheckHook,
+  nodejs-slim,
 }:

 buildNpmPackage rec {
   pname = "basedpyright";
   version = "1.38.2";

+  nodejs = nodejs-slim;
+
   src = fetchFromGitHub {
     owner = "detachhead";
     repo = "basedpyright";
```
error log
```
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/axb9d0xvh1nix4a82xhpp73qqc6pjcwk-node-v24.13.0.tar.xz
source root is node-v24.13.0
setting SOURCE_DATE_EPOCH to timestamp 1768262009 of file "node-v24.13.0/vcbuild.bat"
Running phase: patchPhase
applying patch /nix/store/82m4lc89fl843b7vmqpqfdb8cs1b52vf-configure-emulator.patch
patching file common.gypi
patching file configure.py
Hunk #1 succeeded at 113 (offset 1 line).
Hunk #2 succeeded at 2412 (offset 130 lines).
patching file node.gyp
Hunk #1 succeeded at 724 (offset 21 lines).
Hunk #2 succeeded at 744 (offset 21 lines).
Hunk #3 succeeded at 1054 (offset 42 lines).
Hunk #4 succeeded at 1535 (offset 55 lines).
patching file tools/v8_gypfiles/v8.gyp
Hunk #1 succeeded at 143 (offset 31 lines).
Hunk #2 succeeded at 264 (offset 31 lines).
Hunk #3 succeeded at 493 (offset 38 lines).
Hunk #4 succeeded at 1908 (offset 63 lines).
applying patch /nix/store/j4p9lc7z8hi4g40cpqpj3qxb9a7bvanp-configure-armv6-vfpv2.patch
patching file configure.py
Hunk #1 succeeded at 49 with fuzz 1 (offset -1 lines).
applying patch /nix/store/igz0qnjkvwi4f2mn7i13h3ndxl9n5ryi-node-npm-build-npm-package-logic.patch
patching file deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
patching file deps/npm/node_modules/pacote/lib/git.js
Hunk #1 succeeded at 178 (offset -10 lines).
patching file deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
Hunk #1 succeeded at 745 (offset 5 lines).
patching file deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
Hunk #1 succeeded at 133 with fuzz 1 (offset -14 lines).
applying patch /nix/store/57n0csr7hpdd0y91ljxpiwlfw7fsx3kl-use-correct-env-in-tests.patch
patching file test/parallel/test-child-process-default-options.js
patching file test/parallel/test-child-process-env.js
patching file test/parallel/test-child-process-exec-env.js
applying patch /nix/store/p2mhv95s89kaqmdynhz6y6asalf8y4dh-bin-sh-node-run-v22.patch
patching file test/fixtures/run-script/node_modules/.bin/positional-args
applying patch /nix/store/3za8p3x3hjfr1a9b1lc3z4aapp9sm2ja-use-nix-codesign.patch
patching file test/parallel/test-macos-app-sandbox.js
applying patch /nix/store/nf5qia29mzasf2idq21pldcbxyxgwdjy-869d0cbca3b0b5e594b3254869a34d549664e089.patch?full_index=1
patching file test/fixtures/icu/localizationData-v74.2.json
Running phase: installPhase

```
