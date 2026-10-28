From: "oriionn" <oriionn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zedis: init at 0.15.0
Date: Wed, 28 Oct 2026 22:03:02 +0000
Message-ID: <579001.rc4406547492@nixpkgs.nixlore.dev>
In-Reply-To: <579001.rc4401393872@nixpkgs.nixlore.dev>
References: <579001@nixpkgs.nixlore.dev> <579001.rc4401393872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579001#discussion_r4406547492
X-GitHub-Login: oriionn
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

I tested multiple configurations. `wayland` needs to be loaded at runtime (in `postFixup`). `libxkbcommon` is required in `buildInputs` but not in `postFixup` (runtime loading).
