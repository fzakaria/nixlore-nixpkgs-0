From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 18 Oct 2026 14:25:11 +0000
Message-ID: <572622.rc4307389460@nixpkgs.nixlore.dev>
In-Reply-To: <572622.patch.67570627dc6a@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.patch.67570627dc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4307389460
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installFonts ];
> +
> +  # The apps read fonts/manifest.txt and the paths it lists from CRAFT_FONTS_DIR,
> +  # so mirror upstream's tree here, pointing at the fonts installFonts installed.
> +  postInstall = ''
> +    cp -r fonts $out/fonts

I don't understand your changes. You are still using both `installFonts` AND `cp ... `. This is how you end up with twice the fonts copied over in $out.

Can you please avoid that ?
