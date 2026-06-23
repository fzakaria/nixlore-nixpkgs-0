From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Tue, 23 Jun 2026 23:14:31 +0000
Message-ID: <534694.rc3463512545@nixpkgs.nixlore.dev>
In-Reply-To: <534694.patch.8bed1ba09d4a@nixpkgs.nixlore.dev>
References: <534694@nixpkgs.nixlore.dev> <534694.patch.8bed1ba09d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694#discussion_r3463512545
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -51,16 +53,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ]
>    ++ lib.optional useSystemd systemd;
>  
> -  # Only default feature is systemd
> -  buildNoDefaultFeatures = !useSystemd;
> +  dontCargoInstall = true;

I would argue that having this after `makeFlags` is probably better? I typically organize my attributes according to where they are used, with quite a few exceptions.
