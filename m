From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] scikit-build-core: Add setup hook to handle cmake flags
Date: Thu, 07 Aug 2025 22:16:49 +0000
Message-ID: <431701.c3166007625@nixpkgs.nixlore.dev>
In-Reply-To: <431701@nixpkgs.nixlore.dev>
References: <431701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431701#issuecomment-3166007625
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK your request is fair. It was a bit challenging, due to the non trivial `;` separator between cmake flags in the `SKBUILD_CMAKE_ARGS` variable, but I think it's working now. Here's how I tested it:

```patch
diff --git i/pkgs/development/python-modules/units-llnl/default.nix w/pkgs/development/python-modules/units-llnl/default.nix
index f04d3c73f7f2..3b1fec71a2f3 100644
--- i/pkgs/development/python-modules/units-llnl/default.nix
+++ w/pkgs/development/python-modules/units-llnl/default.nix
@@ -36,9 +36,8 @@ buildPythonPackage {
     ninja
   ];
   dontUseCmakeConfigure = true;
-  cmakeFlags = cmakeFlags ++ [
-    (lib.cmakeBool "UNITS_BUILD_PYTHON_LIBRARY" true)
-  ];
+  cmakeFlags = cmakeFlags;
+  env.SKBUILD_CMAKE_ARGS = (lib.cmakeBool "UNITS_BUILD_PYTHON_LIBRARY" true);
 
   # Also upstream turns off testing for the python build so it seems, see:
   # https://github.com/LLNL/units/blob/v0.13.1/pyproject.toml#L65-L66 However
```

It simply built - as expected.
