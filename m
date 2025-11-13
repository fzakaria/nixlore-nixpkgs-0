From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Thu, 13 Nov 2025 08:19:10 +0000
Message-ID: <455683.rc2522234636@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc2521649836@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc2521649836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2522234636
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  '';
> +
> +  # Change some env variables, move a bunch of stuff under .config for modding purposes, symlink a desktop entry
> +  postInstall = ''
> +    wrapProgram $out/bin/Cubyz \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
> +      --prefix VK_LAYER_PATH : "${vulkan-validation-layers}/share/vulkan/explicit_layer.d" \
> +      --run "

Feels like overcomplicating it, isn't this exactly what wrapProgram is for?
