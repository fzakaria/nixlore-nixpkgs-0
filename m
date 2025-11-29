From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Sat, 29 Nov 2025 01:22:22 +0000
Message-ID: <464650.rc2572706236@nixpkgs.nixlore.dev>
In-Reply-To: <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2572706236
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  buildInputs = [
> +    glib-networking
> +    gsettings-desktop-schemas
> +  ];
> +
> +  runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (
> +    lib.makeLibraryPath [

Isn't `runtimeDependencies` supposed to be a list? I definitely could be wrong, but I'm not sure it makes sense to make it a string.

And actually, isn't it just an `autoPatchelfHook` thing? It might make more sense to set the library path in a `let` somewhere and directly reference it in `postBuild`, see e.g. [how nvidia-x11 does it](https://github.com/NixOS/nixpkgs/blob/6a49303095abc094ee77dc243a9e351b642e8e75/pkgs/os-specific/linux/nvidia-x11/settings.nix#L88-L94). I'm pretty sure the current implementation only works because `mkDerivation` allows you to pass arbitrary values to it.
