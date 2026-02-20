From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Fri, 20 Feb 2026 21:33:04 +0000
Message-ID: <455683.rc2835181769@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2835181769
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    wrapProgram $out/bin/Cubyz \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
> +      --prefix VK_LAYER_PATH : "${vulkan-validation-layers}/share/vulkan/explicit_layer.d" \
> +      --run "
> +        mkdir -p \$HOME/.config/cubyz/logs
> +        mkdir -p \$HOME/.config/cubyz/assets
> +        cd \$HOME/.config/cubyz
> +        [ ! -d \$HOME/.config/cubyz/assets/cubyz ] && cp -pr $out/assets/cubyz \$HOME/.config/cubyz/assets/

I really dislike this, users will run with outdated assets after package updates. Can't we patch the game to load the assets from nix store?
