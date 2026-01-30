From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix overrideAttrs not behaving as expected
Date: Fri, 30 Jan 2026 09:19:36 +0000
Message-ID: <459488.rc2745355741@nixpkgs.nixlore.dev>
In-Reply-To: <459488.rc2729685914@nixpkgs.nixlore.dev>
References: <459488@nixpkgs.nixlore.dev> <459488.rc2729685914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459488#discussion_r2745355741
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

And could you compare it to the simplified version? Also, I noticed you haven't used `finalAttrs: oldAttrs:` pattern of `.overrideAttrs`.
