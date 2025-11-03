From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Mon, 03 Nov 2025 03:09:43 +0000
Message-ID: <457185.c3478756864@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3478756864
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also built the same `-A rustc -A cargo -A tests.buildRustCrate.tests -A fd` on `x86_64-darwin` (with the patch above applied), and seeing:
```
ERROR: Difference in expected output files in /nix/store/v1dspk4zvx2nzv0gpvz5hz2d62fzwhf6-rust_nixtestcrate-0.1.0
=== Got:
  ./bin/test_binary1
  ./bin/test_binary1.dSYM/Contents/Info.plist
  ./bin/test_binary1.dSYM/Contents/Resources/DWARF/test_binary1
  ./bin/test_binary1.dSYM/Contents/Resources/Relocations/x86_64/test_binary1.yml
=== Expected:
  ./bin/test_binary1
  ./bin/test_binary1.dSYM/Contents/Info.plist
  ./bin/test_binary1.dSYM/Contents/Resources/DWARF/test_binary1
=== Diff:
  @@ -1,3 +1,4 @@
   ./bin/test_binary1
   ./bin/test_binary1.dSYM/Contents/Info.plist
   ./bin/test_binary1.dSYM/Contents/Resources/DWARF/test_binary1
  +./bin/test_binary1.dSYM/Contents/Resources/Relocations/x86_64/test_binary1.yml
---
```
there for `tests.buildRustCrate.tests.crateBinWithPath`.
Do we need the file contents or just the directory structure?
