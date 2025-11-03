From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Mon, 03 Nov 2025 11:49:40 +0000
Message-ID: <457185.c3480133097@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3480133097
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need the file contents or just the directory structure?

Figured it out, tests pass on aarch64-darwin & x86_64-darwin with:
```patch
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index 50e045921387..d5c56858c6a4 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -772,10 +772,11 @@ rec {
         ]
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
           # On Darwin, the debug symbols are in a separate directory.
           "./bin/test_binary1.dSYM/Contents/Info.plist"
           "./bin/test_binary1.dSYM/Contents/Resources/DWARF/test_binary1"
+          "./bin/test_binary1.dSYM/Contents/Resources/Relocations/${stdenv.hostPlatform.rust.platform.arch}/test_binary1.yml"
         ];
       };
 
       crateBinNoPath1Outputs = assertOutputs {
         name = "crateBinNoPath1";

```
