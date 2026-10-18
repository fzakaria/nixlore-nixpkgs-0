From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 18 Oct 2026 17:54:17 +0000
Message-ID: <572622.rc4308064984@nixpkgs.nixlore.dev>
In-Reply-To: <572622.rc4307389460@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.rc4307389460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4308064984
X-GitHub-Login: gaelj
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

Built and run wordcraft successively (note: it currently requires font-craft rev 8dcdacd5153e64560d109541a47d806f26f048c0), all good:

https://github.com/user-attachments/assets/8169ec7c-99f8-4bf6-9b65-ce04a5a4aea4

After checking, it looks like the only mandatory things we must do is set `meta.license`, so I guess they can go away.
