From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Thu, 08 Oct 2026 13:38:48 +0000
Message-ID: <571418.rc4219641975@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4219641975
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    vulkan-loader
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    install -Dm444 $sourceRoot/packaging/linux/ai.storyteller.photocraft.desktop \
> +      $out/share/applications/ai.storyteller.photocraft.desktop
> +    substituteInPlace $out/share/applications/ai.storyteller.photocraft.desktop \
> +      --replace-fail 'Exec=photocraft %F' "Exec=$out/bin/photocraft %F"

Using `makeDesktopItem` is also an option; that might save some of the tedious installation scripts
