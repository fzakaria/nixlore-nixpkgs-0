From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix overrideAttrs not behaving as expected
Date: Mon, 26 Jan 2026 23:35:48 +0000
Message-ID: <459488.rc2729685914@nixpkgs.nixlore.dev>
In-Reply-To: <459488.patch.fe848c33f13e@nixpkgs.nixlore.dev>
References: <459488@nixpkgs.nixlore.dev> <459488.patch.fe848c33f13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459488#discussion_r2729685914
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -29,7 +29,16 @@
> [...]
> +  # Do not break overrideAttrs on this package
> +  inherit
> +    (bluez-headers.overrideAttrs (_: {
> +      inherit (finalAttrs) version;
> +      __intentionallyOverridingVersion = true;
> +    }))
> +    src
> +    ;

Could you explain exactly what didn't work before this commit? Are you talking about a classic `.overrideAttrs` of both the `version` and the `src`?
