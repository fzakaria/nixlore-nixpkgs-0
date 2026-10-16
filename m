From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.25.1 -> 0.25.2
Date: Fri, 16 Oct 2026 08:43:15 +0000
Message-ID: <574614.rc4292598771@nixpkgs.nixlore.dev>
In-Reply-To: <574614.rc4290735788@nixpkgs.nixlore.dev>
References: <574614@nixpkgs.nixlore.dev> <574614.rc4290735788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574614#discussion_r4292598771
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -174,18 +174,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.asl20;
> -    platforms = lib.platforms.all;
> +    mainProgram = "qwen";
>      maintainers = with lib.maintainers; [
>        lonerOrz
>      ];
> +    platforms = lib.platforms.all;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

On `sourceProvenance`: I assumed `--ignore-scripts` would keep everything `fromSource`, but turns out it doesn't — it still leaves the prebuilt binaries that come with the npm packages, and the prod deps carry third-party bytecode too. So I added `binaryNativeCode` and `binaryBytecode`.

On `platforms`: sure, lib.meta.availableOn does treat a missing `meta.platforms` as supporting all platforms ([lib/meta.nix](https://github.com/NixOS/nixpkgs/blob/3bee6679db5a472cab8749fdf03314481822d413/lib/meta.nix#L366)), but the stdenv docs still want it listed explicitly ([meta.chapter.md](https://github.com/NixOS/nixpkgs/blob/3bee6679db5a472cab8749fdf03314481822d413/doc/stdenv/meta.chapter.md#platforms-var-meta-platforms)), so I kept `lib.platforms.all`.

Thanks!
