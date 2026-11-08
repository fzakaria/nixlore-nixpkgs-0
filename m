From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: don't copy arrpc into app.asar
Date: Sun, 08 Nov 2026 21:32:33 +0000
Message-ID: <585064.rc4507883327@nixpkgs.nixlore.dev>
In-Reply-To: <585064.patch.fe085d6bc366@nixpkgs.nixlore.dev>
References: <585064@nixpkgs.nixlore.dev> <585064.patch.fe085d6bc366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585064#discussion_r4507883327
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
> @@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
>      # disable auto update for bun
>      substituteInPlace scripts/build/compileArrpc.mts \
>        --replace-fail -baseline ""
> +
> +    # Don't copy arrpc into app.asar
> +    substituteInPlace package.json \
> +      --replace-fail '"static",' '"static", "!static/dist/arrpc*",'

Nit: you could use `jq` to make this less brittle, but it is fine as is
