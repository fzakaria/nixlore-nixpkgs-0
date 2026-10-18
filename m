From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 18 Oct 2026 16:36:01 +0000
Message-ID: <572622.rc4307808934@nixpkgs.nixlore.dev>
In-Reply-To: <572622.rc4307389460@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.rc4307389460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4307808934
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

OK I have tested this thing locally now and I prefer this version.

The only remaining question is:

Should we copy ATTRIBUTION.md README.md LICENSE-MIT, LICENSE-APACHE files ?
