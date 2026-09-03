From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdotool: init at 0.5.3
Date: Thu, 03 Sep 2026 18:51:54 +0000
Message-ID: <559597.rc3927677359@nixpkgs.nixlore.dev>
In-Reply-To: <559597.rc3927619544@nixpkgs.nixlore.dev>
References: <559597@nixpkgs.nixlore.dev> <559597.rc3927619544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559597#discussion_r3927677359
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wd/wdotool/package.nix b/pkgs/by-name/wd/wdotool/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-0sifatYl+aGX+on2mXlMJg7/zKjpORNV3pEv9ZcdZZI=";
> +
> +  cargoBuildFlags = [ "--package=wdotool" ];
> +  cargoTestFlags = finalAttrs.cargoBuildFlags;
> +
> +  strictDeps = true;

Probably best to follow whatever defaults `buildRustPackage` declares and not pin explicitly, here, in case (for some strange reason) this policy/default reverts. Thanks for the heads-up.
