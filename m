From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 19:41:07 +0000
Message-ID: <537429.rc3508617006@nixpkgs.nixlore.dev>
In-Reply-To: <537429.rc3507755497@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.rc3507755497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3508617006
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/binfmt-magics.nix b/nixos/lib/binfmt-magics.nix
> @@ -95,11 +95,11 @@
> [...]
>      magicOrExtension = ''\x00asm'';
>      mask = ''\xff\xff\xff\xff'';
>    };
> -  wasm64-wasi = {
> +  wasm64-wasip1 = {
>      magicOrExtension = ''\x00asm'';
>      mask = ''\xff\xff\xff\xff'';
>    };

Yeah, I basically just hit these because they turned up while grepping. It's awkward because wasip2 will _also_ match these magic numbers. I'm somewhat reluctant to think too hard about this because it's unlikely anything too critical is relying on it and it can be fixed up later if it does turn out to matter.
