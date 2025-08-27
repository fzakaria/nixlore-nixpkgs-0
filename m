From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Modular services: no `pkgs`
Date: Wed, 27 Aug 2025 10:21:46 +0000
Message-ID: <435092.rc2303510838@nixpkgs.nixlore.dev>
In-Reply-To: <435092.rc2295788705@nixpkgs.nixlore.dev>
References: <435092@nixpkgs.nixlore.dev> <435092.rc2295788705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435092#discussion_r2303510838
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
> @@ -7,6 +7,8 @@
>    ghostunnel,
>    apple-sdk_12,
>    darwinMinVersionHook,
> +  writeScript,
> +  runtimeShell,
>  }:

Yes, that should work, except we'll need to use `setFunctionArgs` because these aren't normal functions; it needs that change in `importApply`, or in a new helper.
