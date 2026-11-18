From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 15:19:50 +0000
Message-ID: <587981.rc4616319609@nixpkgs.nixlore.dev>
In-Reply-To: <587981.rc4571888698@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.rc4571888698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4616319609
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  postFixup = ''
> +    patchelf $out/bin/playit-gui --add-rpath ${
> +      lib.makeLibraryPath [
> +        vulkan-loader
> +        wayland
> +      ]
> +    }

Maybe `autoPatchelfHook` works here instead. You'd need to put `runtimeDependencies` with `vulkan-loader` and `wayland`. I haven't tested it myself.
