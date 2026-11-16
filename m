From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Mon, 16 Nov 2026 05:09:04 +0000
Message-ID: <587973.rc4582175514@nixpkgs.nixlore.dev>
In-Reply-To: <587973.rc4575779006@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev> <587973.rc4575779006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973#discussion_r4582175514
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -50,7 +62,7 @@ let
>            --frozen-lockfile \
>            --ignore-scripts \
>            --no-progress \
> -          --os="*"
> +          --os="${installOs}"

Yes, we do need it: `bun` is in `nativeBuildInputs`, so without the flag its default OS is the **build** platform, not the target — a Linux builder producing a Darwin `node_modules` would install the Linux prebuilts. Deriving it from `stdenv.hostPlatform` keeps this fixed-output derivation a function of the target only, which is what `outputHash` is meant to cover. Every cross target today is Linux-on-Linux, so the output is identical either way; say the word and I'll drop it.
