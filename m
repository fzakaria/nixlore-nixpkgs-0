From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Wed, 29 Oct 2025 19:10:39 +0000
Message-ID: <456547.r3395624201@nixpkgs.nixlore.dev>
In-Reply-To: <456547@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#pullrequestreview-3395624201
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on @doronbehar's [suggestion in PR #431181](https://github.com/NixOS/nixpkgs/pull/431181/files#r2469119098), we could potentially simplify this a bit via self-reference.

This could eliminate the `preConfigure` hook by making `mesonFlags` depend directly on `gst-python.doCheck`, which establishes a single point where `doCheck` controls both whether tests run and whether meson builds test targets.

```diff
diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index fee948c55e16..8f22792e7aed 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -14,6 +14,7 @@
   gst_all_1,
   isPy3k,
   directoryListingUpdater,
+  gst-python,
 }:

 buildPythonPackage rec {
@@ -73,18 +74,11 @@ buildPythonPackage rec {
     "-Dpygi-overrides-dir=${placeholder "out"}/${python.sitePackages}/gi/overrides"
     # Exec format error during configure
     "-Dpython-exe=${python.pythonOnBuildForHost.interpreter}"
+    # Disable the meson tests option when tests are disabled to prevent
+    # the build from looking for test dependencies in `checkInputs`.
+    (lib.mesonEnable "tests" gst-python.doCheck)
   ];

-  preConfigure = ''
-    # This is needed to prevent the project from looking for `gst-rtsp-server`
-    # from `checkInputs`.
-    #
-    # TODO: This should probably be moved at least partially into the Meson hook.
-    if [ -z "$doInstallCheck" ]; then
-      mesonFlagsArray+=(${lib.mesonEnable "tests" false})
-    fi
-  '';
-
   # Tests are very flaky on Darwin.
   # See: https://github.com/NixOS/nixpkgs/issues/454955
   #
```

With `gst-python` from the function arguments referring to the final fixed-point result of the package, when `doCheck` is `false` (either due to Darwin or cross-compilation), meson automatically gets configured with `-Dtests=disabled`, preventing it from looking for test dependencies. I think this accomplishes the same goal as the current `preConfigure` hook.

The current implementation seems to work fine, so this is just a suggestion to sync up with the discussion from #431181 and partly address your TODO now.

~I should note I did NOT test this yet.~ -> https://github.com/NixOS/nixpkgs/pull/456547#issuecomment-3463751468
