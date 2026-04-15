From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: symlinkJoin: breaks with `__structuredAttrs = true;`
Date: Wed, 15 Apr 2026 22:30:30 +0000
Message-ID: <510434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510434
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered in #510425.

`nixpkgs-vet` now requires that `_structuredAttrs = true;` is set in all new packages in `pkgs/by-name`. However builds will break if used in a `symlinkJoin`.

#### MVRE

`pkgs/by-name/he/hello-structuredattrs/package.nix`, on top of 6a2e95c7ad3754da5a59246b10924e96a2d13932
```nix
{ hello, symlinkJoin }:
symlinkJoin {
  pname = "hello-structuredAttrs";
  inherit (hello) version meta;

  __structuredAttrs = true;

  paths = [ hello ];

  postBuild = ''
    set -x
    test -f $out/bin/hello
  '';
}
```
```ShellSession
$ nix-build -A hello-structuredattrs
this derivation will be built:
  /nix/store/z173jfvixahykdqbw5xz5xk2h2aafx9n-hello-structuredAttrs-2.12.3.drv
building '/nix/store/z173jfvixahykdqbw5xz5xk2h2aafx9n-hello-structuredAttrs-2.12.3.drv'...
structuredAttrs is enabled
+++ test -f /nix/store/503qvbvax83d6x5ismh6bhlvcssn7px7-hello-structuredAttrs-2.12.3/bin/hello
+ exitHandler
+ exitCode=1
+ set +e
[snip, build fails]
```
The same code snippet above works as intended without `__structuredAttrs = true;`.

<hr />

This probably has to do with [`__structuredAttrs` being a replacement for `passAsFile`](https://nix.dev/manual/nix/2.34/language/advanced-attributes#adv-attr-structuredAttrs). `symlinkJoin` uses `passAsFile` for `paths` so that is likely why the [for loop](https://github.com/NixOS/nixpkgs/blob/c2dc41a80a5310e5672e457852e7bb7eeb31bde5/pkgs/build-support/trivial-builders/default.nix#L560) turns out empty.

The following patch fixed the MVRE, but posting as an issue anyways since someone better at nixpkgs can do it properly :)
```patch
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 94b7d04e0d..89e798e32f 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -557,7 +557,9 @@
         paths = mapPaths (path: "${path}${stripPrefix}") paths;
         buildCommand = ''
           mkdir -p $out
-          for i in $(cat $pathsPath); do
+          for i in ${
+            if finalAttrs.__structuredAttrs or false then ''"''${paths[@]}"'' else "$(cat $pathsPath)"
+          }; do
             ${optionalString (!failOnMissing) "if test -d $i; then "}${lndir}/bin/lndir -silent $i $out${
               optionalString (!failOnMissing) "; fi"
             }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510434
