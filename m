From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: init at 2.1.0
Date: Wed, 20 May 2026 13:18:09 +0000
Message-ID: <508631.rc3274221070@nixpkgs.nixlore.dev>
In-Reply-To: <508631.rc3067771116@nixpkgs.nixlore.dev>
References: <508631@nixpkgs.nixlore.dev> <508631.rc3067771116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508631#discussion_r3274221070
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

X11 works after all, the environment check is just slightly different. For Zed, it is sufficient to set `WAYLAND_DISPLAY` to an empty string to trigger the X11 fallback on a Wayland desktop with Xwayland. For Gram, you actually have to unset `WAYLAND_DISPLAY` and set `XDG_SESSION_TYPE` to something else than `wayland`.
