From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlax: init at 1.3.2
Date: Tue, 30 Sep 2025 14:23:29 +0000
Message-ID: <447482.rc2391737533@nixpkgs.nixlore.dev>
In-Reply-To: <447482.patch.e4d4cfae705c@nixpkgs.nixlore.dev>
References: <447482@nixpkgs.nixlore.dev> <447482.patch.e4d4cfae705c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447482#discussion_r2391737533
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlax/package.nix b/pkgs/by-name/hy/hyprlax/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Smooth parallax wallpaper animations for Hyprland";
> +    homepage = "https://github.com/sandwichfarm/hyprlax";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.oncaged ];
> +  };

you must also specify platforms, as plain `mkDerivation` doesn't have any predefined. you can inherit platforms from Hyprland:
```suggestion
    inherit (hyprland.meta) platforms;
  };
```

\*Hyprland's ecosystem

`meta.mainProgram` isn't necessary, as both executables seem to be equally important
