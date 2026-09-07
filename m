From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Mon, 07 Sep 2026 02:22:46 +0000
Message-ID: <560590.c5564165433@nixpkgs.nixlore.dev>
In-Reply-To: <560590@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#issuecomment-5564165433
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this bump causes most of the `test_cpu*` tests in `opencolorio` to segfault on my end (x86_64-linux). Can you confirm this?

When running the `test_cpu_exec` binary manually:

```
[ 129/1169] [Config / inactive_color_space_precedence                    ] - PASSED
/build/source/tests/cpu/Config_tests.cpp:6502:
FAILED: exception thrown from config = OCIO::Config::CreateFromStream(is): "Error: Loading the OCIO profile failed. yaml-cpp: error at line 25, column 1: plain value cannot start with flow indicator character"
Segmentation fault         (core dumped) ./test_cpu_exec
```

Edit: Seems like one of their tests has intentionally messy YAML that turns out to not actually be valid, so [`yaml-cpp` throws an error on that now](https://github.com/jbeder/yaml-cpp/commit/1f2b841949de53366508d44e59a6d5bbac562fa3).

```diff
diff --git a/pkgs/by-name/op/opencolorio/package.nix b/pkgs/by-name/op/opencolorio/package.nix
index a18f3a0f3843..aeb6c04294eb 100644
--- a/pkgs/by-name/op/opencolorio/package.nix
+++ b/pkgs/by-name/op/opencolorio/package.nix
@@ -32,7 +32,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-b4tdQ9VH9M7hAD5Uuxu4QKwwpaVwroj/Bvg+Zsy0M1M=";
   };
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  # This is *not* how you express a multi-line array in YAML...
+  postPatch = ''
+    substituteInPlace tests/cpu/Config_tests.cpp \
+      --replace-fail \
+        'inactive_colorspaces: [cs1\t\n   \n,   \ncs2]\n' \
+        'inactive_colorspaces:\t\n   \n   - \t   cs1\t\n\n   \n   -\tcs2\t  \t\n'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # these tests don't like being run headless on darwin. no builtin
     # way of skipping tests so this is what we're reduced to.
     substituteInPlace tests/cpu/Config_tests.cpp \
```

This is the messiest that I could get working. This'll need a report on the `opencolorio` repo…
