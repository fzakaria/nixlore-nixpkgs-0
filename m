From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Sat, 14 Nov 2026 06:15:20 +0000
Message-ID: <587981.rc4571888698@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4571888698
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114061520.2mzadbQ2QG8sKkURAvG1P6E9GqX52nZdumAxUMgwZFM@z>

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

Playit uses ZED's [gpui](https://github.com/playit-cloud/playit-agent/blob/bddcbed5e31e697f3b5793dedc05e934faaf6207/packages/playit-gui/Cargo.toml#L23) library for UI, which requires Vulkan at runtime. I don't really fully understand how this all works, but I copied what was in zed, and UI worked for me 😅 
https://github.com/NixOS/nixpkgs/blob/f1e5c356f35d07e7b71a6b5e6c9338e0b029e0c0/pkgs/by-name/ze/zed-editor/package.nix#L227-L234
