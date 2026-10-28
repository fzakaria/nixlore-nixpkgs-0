From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zedis: init at 0.15.0
Date: Wed, 28 Oct 2026 13:51:37 +0000
Message-ID: <579001.rc4401393872@nixpkgs.nixlore.dev>
In-Reply-To: <579001.patch.9a01c9a2cd8e@nixpkgs.nixlore.dev>
References: <579001@nixpkgs.nixlore.dev> <579001.patch.9a01c9a2cd8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579001#discussion_r4401393872
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zedis/package.nix b/pkgs/by-name/ze/zedis/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/zedis \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          vulkan-loader
> +          wayland

Are you sure that zedis loads wayland and libxkbcommon at run time instead of linking against them
