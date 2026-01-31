From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Sat, 31 Jan 2026 15:02:05 +0000
Message-ID: <483705.rc2749656497@nixpkgs.nixlore.dev>
In-Reply-To: <483705.rc2748263616@nixpkgs.nixlore.dev>
References: <483705@nixpkgs.nixlore.dev> <483705.rc2748263616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483705#discussion_r2749656497
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -14,26 +18,48 @@
> [...]
>      installShellFiles
>      makeBinaryWrapper
>      pkg-config
>    ];
>  
> -  buildInputs = [ openssl ];
> +  buildInputs = [
> +    libclang.lib

I’ve also tested with `libclang`, and it builds successfully on Darwin.

Just to confirm: should we keep `lib.getLib libclang` as it is now, or would you prefer switching to `libclang` directly?

I’ll try to update this to 0.93.0
