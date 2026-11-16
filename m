From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equibop: 3.2.2 -> 3.3.4
Date: Mon, 16 Nov 2026 20:02:20 +0000
Message-ID: <589090.rc4590839060@nixpkgs.nixlore.dev>
In-Reply-To: <589090.patch.9594e3b4c0c3@nixpkgs.nixlore.dev>
References: <589090@nixpkgs.nixlore.dev> <589090.patch.9594e3b4c0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589090#discussion_r4590839060
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
> @@ -39,10 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -    # disable auto update for bun
> -    substituteInPlace scripts/build/compileArrpc.mts \
> -      --replace-fail -baseline ""
> -
>      # Don't copy arrpc into app.asar
>      substituteInPlace package.json \
>        --replace-fail '"static",' '"static", "!static/dist/arrpc*",'

I think this could be removed too now that we're removing arrpc. Doesn't seem to fail the build as is, though, so I'm going to investigate later.
