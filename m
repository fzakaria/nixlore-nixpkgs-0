From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: fix emoji display on darwin
Date: Mon, 05 Jan 2026 15:23:36 +0000
Message-ID: <477162.rc2661874352@nixpkgs.nixlore.dev>
In-Reply-To: <477162.patch.fb30e60e5f86@nixpkgs.nixlore.dev>
References: <477162@nixpkgs.nixlore.dev> <477162.patch.fb30e60e5f86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477162#discussion_r2661874352
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -14,18 +15,38 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-AJvh6NVFpbPsyzfeii/5muE+i4TwfxhwhDVgMLYOJCM=";
>    };
>  
> +  # On Darwin, bundle termux/wcwidth for proper Unicode 15 emoji support.
> +  # macOS libc has outdated Unicode tables causing wcwidth() to return -1
> +  # for modern emoji, resulting in display corruption.
> +  # See: https://github.com/mawww/kakoune/issues/3059
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin-wcwidth.patch ];

They said linking against ncurses would resolve the issue?

Anyway you should try to submit the patch as it's not a nixpkgs specific issue and we don't want to diverge from upstream too much.
