From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit: fail to build dotnet
Date: Sat, 24 Jan 2026 20:39:03 +0000
Message-ID: <450554.c3795484580@nixpkgs.nixlore.dev>
In-Reply-To: <450554@nixpkgs.nixlore.dev>
References: <450554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450554#issuecomment-3795484580
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dotnet-sdk` is a `nativeCheckInputs` dependency of the `pre-commit` derivation on non-i686 platforms:

https://github.com/NixOS/nixpkgs/blob/523257564973361cc3e55e3df3e77e68c20b0b80/pkgs/by-name/pr/pre-commit/package.nix#L81

The transitive closure on aarch64-darwin:
```
pre-commit
└─ dotnet-sdk-wrapped
   └─ dotnet-sdk
      └─ dotnet-runtime-wrapped
         └─ dotnet-runtime
            └─ dotnet-vmr
               └─ dotnet-stage0-sdk
                  └─ dotnet-stage0-vmr
                     └─ swift-wrapper
                        └─ swift-5.10.1
```
Swift 5.10.1 fails to build due to missing `#include <type_traits>` in bundled LLVM headers: #462451

Hydra confirms — [build 320013206](https://hydra.nixos.org/build/320013206) shows pre-commit with "Dependency failed" propagated from swift-5.10.1.

Not a runtime dep, but the derivation won't build with `doCheck = true` until swift is fixed or `nativeCheckInputs` is made Darwin-conditional like the existing i686Linux guard.
