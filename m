From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Tue, 21 Oct 2025 00:42:59 +0000
Message-ID: <445120.c3424252339@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#issuecomment-3424252339
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LSP package is broken under the current revision because it fails to locate the support library.
```
./results/idris2Packages.idris2Lsp-aarch64-darwin/bin/idris2-lsp --version
Exception: (while loading libidris2_support.dylib) dlopen(libidris2_support.dylib, 0x0002): tried: '/nix/store/261msdyxr2nq29mv6h45iniksn3lrz9m-idris2-wrapped-0.7.0/idris2-0.7.0/lib/libidris2_support.dylib' (no such file), 'libidris2_support.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibidris2_support.dylib' (no such file), '/usr/lib/libidris2_support.dylib' (no such file, not in dyld cache), 'libidris2_support.dylib' (no such file), '/usr/local/lib/libidris2_support.dylib' (no such file), '/usr/lib/libidris2_support.dylib' (no such file, not in dyld cache)
```
