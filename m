From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Mon, 03 Nov 2025 11:43:12 +0000
Message-ID: <455551.rc2486192346@nixpkgs.nixlore.dev>
In-Reply-To: <455551.rc2486019772@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.rc2486019772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2486192346
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
> @@ -93,5 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ liberodark ];
>      platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    # Broken on darwin with latest SDK, see https://github.com/darbyjohnston/feather-tk/issues/1
> +    broken = stdenv.hostPlatform.isDarwin;

I think it’s only temporarily unbuildable, since the issue has actually been fixed. However, because the code has changed significantly, the patch probably can’t be applied directly (if anyone’s interested, feel free to backport it).

But it’s clear that we can resolve this in the next release, so I prefer to mark it as broken for now.
