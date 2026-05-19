From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 12:51:48 +0000
Message-ID: <521761.rc3266399959@nixpkgs.nixlore.dev>
In-Reply-To: <521761.patch.ac6d3384c55f@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.patch.ac6d3384c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3266399959
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -63,30 +69,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postInstall =
> +    lib.optionalString gamemodeSupport ''
> +      wrapProgram $out/bin/taisei \
> +        --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ gamemode ]}
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +      gtk-update-icon-cache "$out/share/icons/hicolor"
> +    '';

This also breaks the linux build, why is it needed?
