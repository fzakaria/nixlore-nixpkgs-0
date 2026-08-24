From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: fix eval for exotic platforms
Date: Mon, 24 Aug 2026 08:22:52 +0000
Message-ID: <554834.c5392557416@nixpkgs.nixlore.dev>
In-Reply-To: <554834@nixpkgs.nixlore.dev>
References: <554834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554834#issuecomment-5392557416
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We previously had
> 
> ```nix
> triplet = lib.getAttr arch {
>   "x86_64" = "x86_64-unknown-linux-gnu";
>   "aarch64" = "aarch64-unknown-linux-gnu";
>   "riscv64" = "riscv64-unknown-linux-gnu";
> };
> ```
> 
> On aarch64-darwin, `triplet` evaluates to `"aarch64-unknown-linux-gnu"`. In `build/config/clang/BUILD.gn`, the string exists, so `--replace-fail "_dir = \"${triplet}\"" "something else"` in `postPatch` works.
> 
> (But we do not need a Linux patch to fix build on darwin, anyway.)
> 
> After this PR, `triplet` becomes `"arm64-apple-darwin"`. This does not exist in `build/config/clang/BUILD.gn`, so keeping `--replace-fail` would break the build.

I see, thanks for the explanation.

Wouldn't it be safer and clearer if we keep `--replace-fail` and make the substitute conditional on `stdenv.hostPlatform.isLinux`?
If it breaks on linux we get clear output + anyone can clearly see it's a linux only replace
