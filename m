From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix darwin build
Date: Mon, 23 Feb 2026 15:43:06 +0000
Message-ID: <489725.rc2841570693@nixpkgs.nixlore.dev>
In-Reply-To: <489725.rc2836811596@nixpkgs.nixlore.dev>
References: <489725@nixpkgs.nixlore.dev> <489725.rc2836811596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489725#discussion_r2841570693
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -119,7 +113,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --dir \
>        -c.asarUnpack="**/*.node" \
>        -c.electronDist=${if stdenv.hostPlatform.isDarwin then "." else "electron-dist"} \
> -      -c.electronVersion=${electron.version}
> +      -c.electronVersion=${electron.version} \
> +      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.identity=null"} # disable code signing on macos, https://github.com/electron-userland/electron-builder/blob/77f977435c99247d5db395895618b150f5006e8f/docs/code-signing.md#how-to-disable-code-signing-during-the-build-process-on-macos

I did this for explaining why a change was made. So I don't find this as a blocker more like an nit that is doing more harm.
