From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] direnv: run stdenv phase hooks
Date: Fri, 06 Nov 2026 15:07:09 +0000
Message-ID: <564930.rc4493893397@nixpkgs.nixlore.dev>
In-Reply-To: <564930.patch.a8aa75e7e845@nixpkgs.nixlore.dev>
References: <564930@nixpkgs.nixlore.dev> <564930.patch.a8aa75e7e845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564930#discussion_r4493893397
X-GitHub-Login: mirkolenz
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

Shouldn't we just put this right after make in installPhase? Otherwise looks good, thanks!
