From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests in Meson when cross-building
Date: Tue, 28 Oct 2025 11:14:14 +0000
Message-ID: <431181.rc2469119098@nixpkgs.nixlore.dev>
In-Reply-To: <431181.patch.3d846ffde591@nixpkgs.nixlore.dev>
References: <431181@nixpkgs.nixlore.dev> <431181.patch.3d846ffde591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431181#discussion_r2469119098
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -73,6 +73,7 @@ buildPythonPackage rec {
>      "-Dpygi-overrides-dir=${placeholder "out"}/${python.sitePackages}/gi/overrides"
>      # Exec format error during configure
>      "-Dpython-exe=${python.pythonOnBuildForHost.interpreter}"
> +    (lib.mesonEnable "tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))

In `cmake.setupHook`, there's:

https://github.com/NixOS/nixpkgs/blob/a429d4640e502fbc820c1f3546bf7d673e5fa567/pkgs/by-name/cm/cmake/setup-hook.sh#L89-L92

Which makes me wonder if we should do something similar for `meson.setupHook`.

Also, a quick `git grep mesonEnable\ \"tests` reveals that most package make this meson flag depend on `finalAttrs.finalPackage.doCheck`. Unfortunately, we don't have [yet](https://github.com/NixOS/nixpkgs/issues/258246), `finalAttrs` pattern support, but I managed to get the same effect with:

```diff
diff --git i/pkgs/development/python-modules/gst-python/default.nix w/pkgs/development/python-modules/gst-python/default.nix
index 12e20e097e81..3d3a44989271 100644
--- i/pkgs/development/python-modules/gst-python/default.nix
+++ w/pkgs/development/python-modules/gst-python/default.nix
@@ -12,6 +12,7 @@
   pygobject3,
   gobject-introspection,
   gst_all_1,
+  gst-python,
   isPy3k,
   directoryListingUpdater,
 }:
@@ -80,6 +81,7 @@ buildPythonPackage rec {
     "-Dpygi-overrides-dir=${placeholder "out"}/${python.sitePackages}/gi/overrides"
     # Exec format error during configure
     "-Dpython-exe=${python.pythonOnBuildForHost.interpreter}"
+    (lib.mesonEnable "tests" gst-python.doCheck)
   ];
 
   # TODO: Meson setup hook does not like buildPythonPackage
```

And tested it with:

```
nix eval --json -Lf. pkgsCross.armv7l-hf-multiplatform.python3.pkgs.gst-python.mesonFlags | jq .
```
