From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Wed, 09 Sep 2026 11:57:43 +0000
Message-ID: <512046.rc3968056307@nixpkgs.nixlore.dev>
In-Reply-To: <512046.rc3636482948@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.rc3636482948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3968056307
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/funkwhale/frontend.nix b/pkgs/by-name/fu/funkwhale/frontend.nix
> @@ -0,0 +1,73 @@
> [...]
> +  inherit (funkwhale) version src;
> +  sourceRoot = "${finalAttrs.src.name}/front";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  patches = [
> +    # yarn 4.14 update breaks this https://github.com/NixOS/nixpkgs/pull/513745

Upstream still hasn't bumped their yarn version so this patch is still needed. https://dev.funkwhale.audio/funkwhale/funkwhale/-/blob/develop/front/package.json?ref_type=heads#L139
