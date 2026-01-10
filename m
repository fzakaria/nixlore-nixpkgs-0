From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] various: remove from xorg namespace
Date: Sat, 10 Jan 2026 16:43:57 +0000
Message-ID: <478700.rc2678809867@nixpkgs.nixlore.dev>
In-Reply-To: <478700.rc2678805958@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev> <478700.rc2678805958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700#discussion_r2678809867
X-GitHub-Login: quantenzitrone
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

its kind of a design error in the nix language that there are no unordered lists for things like lists of dependencies.
