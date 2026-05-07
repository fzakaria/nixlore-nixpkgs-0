From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: only expose unit tests in passthru
Date: Thu, 07 May 2026 11:23:53 +0000
Message-ID: <516804.c4396667086@nixpkgs.nixlore.dev>
In-Reply-To: <516804@nixpkgs.nixlore.dev>
References: <516804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516804#issuecomment-4396667086
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this PR the last days. Thanks for marking it ready, because I cannot do that.
- I propose rewording the comments a bit more to clear up where a sentence starts and ends.
- Furthermore, I thought about overriding the librusty_v8 in the deno build with tests to also use the librusty_v8 build with tests. But there should be no difference in (test) results, so adding the librusty-with-tests build as separate deno test is fine. And we check additional tests in rusty v8 when we add them.
- I wanted to test the changes locally, with `nix-update --build --test deno`, but that fails with `$ nom build --extra-experimental-features 'nix-command flakes' -L --extra-experimental-features 'flakes nix-command' -f /home/ubuntu/jmj95/nixpkgs deno.tests.basic deno.tests.build-with-unit-tests deno.tests.fail-read-file deno.tests.import-json deno.tests.import-ts deno.tests.librusty_v8-tests deno.tests.override deno.tests.overrideDerivation deno.tests.read-file deno.tests.version
error: expression does not evaluate to a derivation (or a set or list of those)`. That is seemingly caused by the ./tests call already beforehand. I guess nixpkgs-update, ofborg etc. ignore non-derivation attributes like `deno.tests.override` and `deno.tests.overrideDerivation`.

```patch
diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 8fb3c0d1eb50..9a8ac938e226 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -92,11 +92,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
   env.RUSTY_V8_ARCHIVE = librusty_v8;

-  # don't run checks on hydra as they've been observed to be flakey for us and
+  # Don't run checks on hydra as they've been observed to be flakey for us and
   # other distros CI: https://gitlab.alpinelinux.org/alpine/aports/-/blob/bec8b026686323b496365b825ad14fdf4473adf2/community/deno/APKBUILD#L79
-  # haven't reproduced on local machines, could be related to doing other builds
+  # We haven't reproduced it on local machines, could be related to doing other builds
   # simultaneously.
-  # a build with tests (+ librusty_v8 tests) is included in `deno.passhtru.tests`
+  # A build with enabled tests (+ librusty_v8 tests) is included in `deno.passhtru.tests`.
   doCheck = false;
   # check related config is left in the main package so if someone uses
   # `overrideAttrs` to always build with tests, it'll all work.
@@ -248,7 +248,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = ./update.sh;
     tests = (callPackage ./tests { }) // {
       build-with-unit-tests = deno.overrideAttrs (fa: {
-        # the tools test suite requires building the test server
+        # The tools test suite requires building the test server
         dontBuild = false;
         # Many tests depend on prebuilt binaries being present at `./third_party/prebuilt`.
         # We provide nixpkgs binaries for these for all platforms, but the test runner itself only handles
@@ -257,7 +257,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           stdenv.hostPlatform.isDarwin
           || (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isx86_64));
       });
-      # also include librusty_v8 tests
+      # Also include librusty_v8 tests
       librusty_v8-tests = librusty_v8.passthru.tests;
     };
     inherit librusty_v8;
diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index ba6ee38ffadb..6828fd4c8ec9 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -153,11 +153,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "fortify3"
   ];

-  # don't run checks on hydra as they've been observed to be flakey for us and
+  # Don't run checks on hydra as they've been observed to be flakey for us and
   # other distros CI: https://gitlab.alpinelinux.org/alpine/aports/-/blob/bec8b026686323b496365b825ad14fdf4473adf2/community/deno/APKBUILD#L79
-  # haven't reproduced on local machines, could be related to doing other builds
+  # We haven't reproduced it on local machines, could be related to doing other builds
   # simultaneously.
-  # a build with tests is included as part of `deno.passhtru.tests` via `librusty_v8.passthru.tests`
+  # A build with enabled tests is included in `passhtru.tests`.
   doCheck = false;
   # check related config is left in the main package so if someone uses
   # `overrideAttrs` to always build with tests, it'll all work.
```

As such, this all looks good.
