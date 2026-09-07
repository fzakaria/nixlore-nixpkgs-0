From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Mon, 07 Sep 2026 17:57:37 +0000
Message-ID: <560590.c5574184548@nixpkgs.nixlore.dev>
In-Reply-To: <560590@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#issuecomment-5574184548
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please reorder the commits to avoid an inbetween state where things are broken (i.e. when bisecting): yaml-cpp 0.9.0 fixes to other packages first, then the bump to 0.9.0.

`starship-sf64`'s `srcOnly yaml-cpp` is actually fine with version 0.8.0 - the CMake compatibility fix is in its `patches`, and `srcOnly` explicitly differs from `pkg.src` by applying all patches.
As for `opencolorio`, the fix just makes their YAML more valid, so I don't expect any issues when used with 0.8.0.

---

Tried to submit a fix to `opencolorio`, but they want a CLA signature, and I do not feel comfortable with giving them my full legal address for a very simple YAML fix… Opened issue https://github.com/AcademySoftwareFoundation/OpenColorIO/issues/2340 instead.

Even smaller fix for the issue, after some more messing around during daytime hours: `yaml-cpp` just wants the continued array elements to be indented properly.

```diff
diff --git a/pkgs/by-name/op/opencolorio/package.nix b/pkgs/by-name/op/opencolorio/package.nix
index 2bec1449e10f..2d745ca4cdba 100644
--- a/pkgs/by-name/op/opencolorio/package.nix
+++ b/pkgs/by-name/op/opencolorio/package.nix
@@ -34,10 +34,11 @@ stdenv.mkDerivation rec {
 
   # This test produces an invalid multi-line array in YAML, which is rejected
   # by yaml-cpp 0.9.0.
+  # https://github.com/AcademySoftwareFoundation/OpenColorIO/issues/2340
   postPatch = ''
     substituteInPlace tests/cpu/Config_tests.cpp --replace-fail \
       'inactive_colorspaces: [cs1\t\n   \n,   \ncs2]\n' \
-      'inactive_colorspaces:\t\n   \n   - \t   cs1\t\n\n   \n   -\tcs2\t  \t\n'
+      'inactive_colorspaces: [cs1\t\n   \n  ,   \n  cs2]\n'
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # these tests don't like being run headless on darwin. no builtin
```
