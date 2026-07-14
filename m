From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: drop simple `x86_64-darwin` mentions
Date: Tue, 14 Jul 2026 16:56:34 +0000
Message-ID: <541145.c4971800241@nixpkgs.nixlore.dev>
In-Reply-To: <541145@nixpkgs.nixlore.dev>
References: <541145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541145#issuecomment-4971800241
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another nitpick thing that might be worth doing, as a low-priority thing, is to clean up the dangling comments that weren't removed in the treewide one. I did some uh... grepping...
```
diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
       # ==> Failed - running iverilog.
-      "x86_64-darwin"

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
       # Broken due to Bun requiring AVX when run via Rosetta 2 on Apple Silicon.
-      "x86_64-darwin"

diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
       # It is unclear why this is only happening on x86_64-darwin
-      "x86_64-darwin"

diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
       # Only supports AArch64 for Darwin.
-      "x86_64-darwin"

diff --git a/pkgs/by-name/oo/ooklaserver/package.nix b/pkgs/by-name/oo/ooklaserver/package.nix
     # Mach-O universal binary with 2 architectures: [x86_64:Mach-O 64-bit executable x86_64] [arm64]
-    "x86_64-darwin" = "OoklaServer-macosx.zip";

diff --git a/pkgs/by-name/p4/p4v/package.nix b/pkgs/by-name/p4/p4v/package.nix
     # this is universal
-    x86_64-darwin = aarch64-darwin;

diff --git a/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix b/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
       # clang++: error: clang frontend command failed with exit code 139
-      "x86_64-darwin"

diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
       # 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
-      "x86_64-darwin"

diff --git a/pkgs/development/python-modules/pcodec/default.nix b/pkgs/development/python-modules/pcodec/default.nix
       # Illegal instruction: 4
-      "x86_64-darwin"

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
       # Fatal Python error: Segmentation fault for x86_64 Darwin in tests/python.py
-      "x86_64-darwin"

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
       # find_isa
-      "x86_64-darwin"

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
-    badPlatforms = [ "x86_64-darwin" ]; # We weren't able to get hashes here
+    badPlatforms = [ ]; # We weren't able to get hashes here

diff --git a/pkgs/by-name/mo/mongocxx/package.nix b/pkgs/by-name/mo/mongocxx/package.nix
-    badPlatforms = [ "x86_64-darwin" ]; # needs sdk >= 10.14
+    badPlatforms = [ ]; # needs sdk >= 10.14

diff --git a/pkgs/by-name/sq/sqlpkg-cli/package.nix b/pkgs/by-name/sq/sqlpkg-cli/package.nix
-      "x86_64-darwin" # assets_test.go:44: BuildAssetPath: unexpected error unsupported platform: darwin-amd64
+      # assets_test.go:44: BuildAssetPath: unexpected error unsupported platform: darwin-amd64
```
Generated with some atrocious regexes
```
rg --no-line-number --color=never --multiline '^diff -|^ \s*#.+\n-.+x86_64-darwin' the-treewide-one.diff | rg --no-line-number --color=never --context-separator= -B2 '^-' > 1.txt
rg --color=never --no-line-number --multiline '^diff --|^-.*x86_64-darwin.*#.*\n\+' the-treewide-one.diff | rg --color=never --no-line-number --context-separator= -B2 '^\+' > 2.txt
```
Plus manual review, discarding these files where there's no dangling comments left
```
pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
pkgs/development/compilers/rust/binary.nix
pkgs/development/compilers/sbcl/default.nix
pkgs/development/python-modules/scalene/default.nix
```
