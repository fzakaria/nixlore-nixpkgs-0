From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Tue, 28 Apr 2026 22:48:58 +0000
Message-ID: <514526.rc3157670957@nixpkgs.nixlore.dev>
In-Reply-To: <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3157670957
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    # inject installPhase in checkPhase...
> +    postCheck = "runPhase installPhase";
> +
> +    # retrieved with:
> +    # wget https://hytale.com/images/logo-h.webp
> +    # convert -fuzz 10% logo-h.webp -trim -background transparent -gravity center -extent 1154x1154 -resize 512x512 logo.png
> +    postInstall = ''
> +      install -Dm444 ${./logo.png} $out/share/icons/hicolor/512x512/apps/hytale-launcher.png

I'm not sure this is really necessary. This would only be for the initial script install as after that the flatpak .desktop file will override this anyway. 

It's also probably not the best idea to commit non-text files to nixpkgs, its large enough as is without lots of images in it too lol.
