From: "srfsh" <srfsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Wed, 08 Jul 2026 11:28:54 +0000
Message-ID: <455683.rc3543534313@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc2835181769@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc2835181769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r3543534313
X-GitHub-Login: srfsh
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

i'd like to also mention that some people wipe their home on every boot, expecting the game to work if the said directory is not persisted (since the expectation is that it would use the assets from the store, like every other game)
