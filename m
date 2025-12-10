From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-fhsenv-bubblewrap:_fix_/usr/lib_to_point_?= =?utf-8?q?to_/usr/lib32_on_i686-=E2=80=A6?=
Date: Wed, 10 Dec 2025 22:22:45 +0000
Message-ID: <468536.c3639202175@nixpkgs.nixlore.dev>
In-Reply-To: <468536@nixpkgs.nixlore.dev>
References: <468536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468536#issuecomment-3639202175
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect the correct approach would be similar `<platform>.libDir`'s implementation:
>
> https://github.com/NixOS/nixpkgs/blob/64d6d4b985078fb86de939f9673d1b0b0d618738/lib/systems/default.nix#L117-L123
>
> In this case, I think we can simplify to:
>
> ```nix
> if stdenv.hostPlatform.is64Bit then
>   "lib64"
> else if stdenv.hostPlatform.is32Bit then
>   "lib32"
> else
>   throw "unsupported host platform: ${stdenv.hostPlatform.system}"
> ```
>
> I can open a PR if wanted.

I think it sounds very reasonable. Please do!
