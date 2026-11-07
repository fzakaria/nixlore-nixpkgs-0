From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] direnv: run stdenv phase hooks
Date: Sat, 07 Nov 2026 20:40:20 +0000
Message-ID: <564930.rc4503651983@nixpkgs.nixlore.dev>
In-Reply-To: <564930.rc4493893397@nixpkgs.nixlore.dev>
References: <564930@nixpkgs.nixlore.dev> <564930.rc4493893397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564930#discussion_r4503651983
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
> @@ -38,11 +37,23 @@ buildGoModule (finalAttrs: {
> [...]
> +
>      make install PREFIX=$out
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    rm -rf "$out/share/fish"

I hadn't thought of that, but yeah that seems resonable. I have done that now.
