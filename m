From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] various: remove from xorg namespace
Date: Sat, 10 Jan 2026 17:59:35 +0000
Message-ID: <478700.rc2678861427@nixpkgs.nixlore.dev>
In-Reply-To: <478700.rc2678805958@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev> <478700.rc2678805958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700#discussion_r2678861427
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
> @@ -134,8 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ffmpeg
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux (
> -    with xorg;
> -    [
> +    [ libpciaccess ]
> +    ++ (with xorg; [

> no unordered lists for things like lists of dependencies

The semantics of some uses of dependency list is order-sensitive though.
