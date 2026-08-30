From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.24.0 -> 8.25.0
Date: Sun, 30 Aug 2026 03:43:52 +0000
Message-ID: <557841.rc3888383715@nixpkgs.nixlore.dev>
In-Reply-To: <557841.patch.8d73224cbbf6@nixpkgs.nixlore.dev>
References: <557841@nixpkgs.nixlore.dev> <557841.patch.8d73224cbbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557841#discussion_r3888383715
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -80,8 +80,11 @@ let
>          pnpmWorkspaces
>          ;
>        inherit pnpm;
> +      prePnpmInstall = ''
> +        pnpm config set fetch-timeout 300000

Non-blocking: Could you add a comment explaining why we set this option, just so there's an explanation somewhere about why we're setting it?
