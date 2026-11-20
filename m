From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 20 Nov 2026 14:39:03 +0000
Message-ID: <583190.rc4643731431@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.15095cc184f3@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.15095cc184f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4643731431
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +          cp -rs ${joined}/* $out/
> +          # Remove the symlinked/read-only nix-support brought over by cp -rs
> +          chmod -R +w $out/nix-support || true
> +          rm -rf $out/nix-support
> +          # Create a fresh, fully writable directory for Nix's fixup hook
> +          mkdir -p $out/nix-support
> +        '';
> +      };

It would be better if corrade could support multiple plugin directories. A common way to do that would be to allow `pluginDirectory` having multiple paths separated by a path separator, eg. https://docs.python.org/3.15/library/os.html#os.pathsep

I guess that would not be too hard to implement, with a for loop in https://github.com/mosra/corrade/blob/c8cfee5897c8334034966ad9fd4e75fef152b028/src/Corrade/PluginManager/AbstractManager.cpp#L412


(and also, maybe a way to initialize `pluginDirectory` from an enviroment variable like `MAGNUM_PLUGIN_PATH` at runtime startup)


@mosra: what would be your opinion on this topic ?
