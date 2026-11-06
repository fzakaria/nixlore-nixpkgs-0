From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Fri, 06 Nov 2026 10:56:14 +0000
Message-ID: <481455.rc4491672451@nixpkgs.nixlore.dev>
In-Reply-To: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4491672451
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mkdir -p $gui/bin
> +    mv $out/bin/cfait-gui $gui/bin/cfait-gui
> +  '';
> +  # Wayland and X11 libs are required at runtime only for cfait-gui since winit uses dlopen
> +  postFixup = ''
> +    patchelf $gui/bin/cfait-gui --add-rpath "${
> +      lib.makeLibraryPath [
> +        wayland

```suggestion
        dbus
        wayland
```

Otherwise you get the following error when trying to open file dialogues [^1].
[^1]: when `zenity`, as a fallback, is not on the path.

> [ERROR] Can't connect to a portal: libdbus-1.so not found

This is because `rfd` uses `dlopen` in its `xdg-portal` implementation.
