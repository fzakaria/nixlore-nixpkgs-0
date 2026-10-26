From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidcraft: init at 0.51.2
Date: Mon, 26 Oct 2026 17:29:02 +0000
Message-ID: <573809.rc4380386940@nixpkgs.nixlore.dev>
In-Reply-To: <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
References: <573809@nixpkgs.nixlore.dev> <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573809#discussion_r4380386940
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  buildInputs = runtimeLibs;
> +
> +  appendRunpaths = [ (lib.makeLibraryPath finalAttrs.buildInputs) ];
> +
> +  postInstall = ''
> +    ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +      install -Dm644 $src/assets/platforms/linux/ai.storyteller.solidcraft.desktop \
> +        $out/share/applications/ai.storyteller.solidcraft.desktop

Not sure because i'm new but `makeDesktopItem` isn't cleaner for this?
Correct me if i'm wrong
