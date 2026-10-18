From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 18 Oct 2026 09:59:50 +0000
Message-ID: <572622.rc4306594119@nixpkgs.nixlore.dev>
In-Reply-To: <572622.rc4304439627@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.rc4304439627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4306594119
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [ installFonts ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # ArtCraft build uses CRAFT_FONTS_DIR with upstream's fonts/ tree (not fontconfig paths).
> +    cp -r fonts $out/fonts

I think you should consider this as a font package, use the installFonts hook, and then use symlink to make it compat with crafts app.
