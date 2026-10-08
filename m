From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Thu, 08 Oct 2026 13:36:03 +0000
Message-ID: <571418.rc4219609680@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4219609680
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +        $out/share/icons/hicolor/''${size}x''${size}/apps/ai.storyteller.photocraft.png
> +    done
> +    install -Dm444 \
> +      $sourceRoot/assets/app-icon/hicolor/scalable/apps/ai.storyteller.photocraft.svg \
> +      $out/share/icons/hicolor/scalable/apps/ai.storyteller.photocraft.svg
> +
> +    wrapProgram $out/bin/photocraft \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"

This should be handled via `patchelf --add-rpath ${lib.makeLibraryPath [ ... ]} $out/bin/photocraft`

Also, you should set `PHOTOCRAFT_SKIP_LIB_CHECK=1` (they even shout-out NixOS [in the source](https://github.com/storytold/photocraft/blob/c9a7d26f6a063de4c1bbd346b860d791fd3467af/apps/photocraft/src/linux_libs.rs#L12))
