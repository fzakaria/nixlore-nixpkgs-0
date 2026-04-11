From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: init at 2.1.0
Date: Sat, 11 Apr 2026 08:03:59 +0000
Message-ID: <508631.rc3067771116@nixpkgs.nixlore.dev>
In-Reply-To: <508631.patch.1023d5dafaca@nixpkgs.nixlore.dev>
References: <508631@nixpkgs.nixlore.dev> <508631.patch.1023d5dafaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508631#discussion_r3067771116
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +  '';
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    patchelf $out/libexec/gram-editor --add-rpath ${
> +      lib.makeLibraryPath [
> +        libGL
> +        vulkan-loader
> +        wayland

Gram currently fails to start on X11 (but works on Wayland), while zed-editor works fine on both Wayland and X11, with the same runtime paths. I guess this needs some investigation into how their windowing setup differs.
