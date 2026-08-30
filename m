From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.24.0 -> 8.25.0
Date: Sun, 30 Aug 2026 03:47:28 +0000
Message-ID: <557841.rc3888389821@nixpkgs.nixlore.dev>
In-Reply-To: <557841.rc3888383715@nixpkgs.nixlore.dev>
References: <557841@nixpkgs.nixlore.dev> <557841.rc3888383715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557841#discussion_r3888389821
X-GitHub-Login: notklea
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

I'd say no to increasing the timeout, unless it specifically for this package fails to download the dependencies otherwise, and is not related to NPM being overloaded.
From a recent(ish) fork, I haven't seen the `fetch-timeout ` pattern.
