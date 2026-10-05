From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Mon, 05 Oct 2026 23:46:25 +0000
Message-ID: <570661.rc4190035404@nixpkgs.nixlore.dev>
In-Reply-To: <570661.patch.6085ae918de1@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.patch.6085ae918de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4190035404
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/navidrome.nix b/nixos/tests/navidrome.nix
> @@ -1,26 +1,23 @@
> [...]
> -        };
> +  nodes.machine = {
> +    services.navidrome = {
> +      enable = true;
> +      withPlugins = p: [
> +        # basic go plugin
> +        p.listenbrainz-daily-playlist
> +        # uses bundleName instead of pname

is this still relevant since bundleName is now `? pname`
