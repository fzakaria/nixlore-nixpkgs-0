From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs-tools: fails to cross-compile
Date: Fri, 13 Nov 2026 14:16:25 +0000
Message-ID: <587651.c6855522068@nixpkgs.nixlore.dev>
In-Reply-To: <587651@nixpkgs.nixlore.dev>
References: <587651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587651#issuecomment-6855522068
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect points me to this:
```
0f479a1756df6059e700bcae0bbfb0d754cf7d55 is the first 'bad' commit
commit 0f479a1756df6059e700bcae0bbfb0d754cf7d55 (HEAD)
Author: Audrey Dutcher <audrey@rhelmot.io>
Date:   Mon Nov 2 18:41:00 2026 -0700

    rust-bindgen: Use clang from rust's llvmPackages
    
    This fixes errors building electron wherein patches would be applied
    assuming that we had clang 23 but secretly we would invoke clang 21.

 pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```
```
❯ git bisect log
git bisect start
# status: waiting for both 'good' and 'bad' commits
# bad: [7b8c72bb3551ee5c2460c053d1890db8f5fba316] rust-addr2line: enable structuredAttrs
git bisect bad 7b8c72bb3551ee5c2460c053d1890db8f5fba316
# status: waiting for 'good' commit(s), 'bad' commit known
# good: [f9a75f41be3a74eab55d3a7679d34ad6cc0da977] nginxModules.moreheaders: 0.40 -> 0.41 (#583039)
git bisect good f9a75f41be3a74eab55d3a7679d34ad6cc0da977
# skip: [c3273a541cee90b830102756008b20b0778a82b4] Merge remote-tracking branch 'origin/staging' into staging-next
git bisect skip c3273a541cee90b830102756008b20b0778a82b4
# skip: [68948a6afea0ee689c7319f0ec0581012b5079c2] python3Packages.zope-schema: use unittestFlags, finalAttrs
git bisect skip 68948a6afea0ee689c7319f0ec0581012b5079c2
# good: [4552dc8154e00c7a74e62fe587597940192a3f78] defuddle: 0.19.5 -> 0.19.6 (#581211)
git bisect good 4552dc8154e00c7a74e62fe587597940192a3f78
# skip: [077cfccd3b8218eda0cb54734996660cf0a134e6] python3Packages.mypy-extensions: adopt
git bisect skip 077cfccd3b8218eda0cb54734996660cf0a134e6
# good: [41fe78509adb2150920e61e863689b0641700ea9] kodiPackages.orftvthek: 1.0.3+matrix.1 -> 1.0.4+matrix.1
git bisect good 41fe78509adb2150920e61e863689b0641700ea9
# skip: [00c30e69273f1242704d2da56dea6b77eda45d69] gcc: apply libgomp UID buffer fix to legacy GCC 16 (#577654)
git bisect skip 00c30e69273f1242704d2da56dea6b77eda45d69
# good: [964de0a0cfa05939b2ba983c1a6bbd64b5a7183d] Merge master into staging-nixos
git bisect good 964de0a0cfa05939b2ba983c1a6bbd64b5a7183d
# skip: [f89b10695c67abe45fc8ae7efec1e8352abcc271] libxfont_2: enable structuredAttrs (#577077)
git bisect skip f89b10695c67abe45fc8ae7efec1e8352abcc271
# skip: [35855da3d5c6094f90e72191b350d8eae43d90db] python3Packages.aiotarfile: use unittestFlags, use finalAttrs
git bisect skip 35855da3d5c6094f90e72191b350d8eae43d90db
# good: [ba150f9bafae90af9e29a7efb1df50a204b1f47b] librsvg: 2.62.91 -> 2.63.0
git bisect good ba150f9bafae90af9e29a7efb1df50a204b1f47b
# skip: [dfe8a0704b0af96a56f49db1df7c0350654d6dc9] Merge staging-next into staging
git bisect skip dfe8a0704b0af96a56f49db1df7c0350654d6dc9
# good: [1102645370fdd9e3633764d2da01bee48f698b64] tranquil-pds: use system zstd (#582391)
git bisect good 1102645370fdd9e3633764d2da01bee48f698b64
# bad: [bb21e8bdeba352ed8bc291e65b3846c3f7f8bc93] airshipper: 0.17 -> 0.18 (#583775)
git bisect bad bb21e8bdeba352ed8bc291e65b3846c3f7f8bc93
# good: [cc0a34f0839e02cc8baa3bf837349cf6922f8459] Dux suite: 2.1.0 -> 2.1.1 (#584096)
git bisect good cc0a34f0839e02cc8baa3bf837349cf6922f8459
# bad: [03b955f14b999ea8f390e79bb663059b4c52f119] staging-next 2026-10-29 (#580394)
git bisect bad 03b955f14b999ea8f390e79bb663059b4c52f119
# bad: [d5479dc2485ba35017271062a373172d2c709327] rust-synapse-compress-state: fix build
git bisect bad d5479dc2485ba35017271062a373172d2c709327
# bad: [1784e776e1e5578082191186923ea75dbb284ef2] Merge branch 'staging-nixos' into staging-next
git bisect bad 1784e776e1e5578082191186923ea75dbb284ef2
# bad: [275922fe12b68d040b23521444dbbd4e811dd2c2] python3Packages.apscheduler: fix test failure (#582020)
git bisect bad 275922fe12b68d040b23521444dbbd4e811dd2c2
# bad: [8cc392db27bea25060676d96f56e92f970c1f09f] rust-bindgen: Use clang from rust's llvmPackages (#582508)
git bisect bad 8cc392db27bea25060676d96f56e92f970c1f09f
# good: [1f8940cb5d73f3d984045a154a5ea56723a5a8da] cosmic-store: use system aws-lc and zstd
git bisect good 1f8940cb5d73f3d984045a154a5ea56723a5a8da
# good: [8be68059e481c52465601cebcf008968c3f9d77e] gleam: use system aws-lc (#582517)
git bisect good 8be68059e481c52465601cebcf008968c3f9d77e
# good: [a048ecb498d4f232d2963b19496bec9b196b990c] Merge remote-tracking branch 'origin/master' into staging-next
git bisect good a048ecb498d4f232d2963b19496bec9b196b990c
# bad: [0f479a1756df6059e700bcae0bbfb0d754cf7d55] rust-bindgen: Use clang from rust's llvmPackages
git bisect bad 0f479a1756df6059e700bcae0bbfb0d754cf7d55
# first 'bad' commit: [0f479a1756df6059e700bcae0bbfb0d754cf7d55] rust-bindgen: Use clang from rust's llvmPackages
```
And it gets fixed by cherry-picking https://github.com/NixOS/nixpkgs/pull/586150.
