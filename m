From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flycast: fix darwin build
Date: Thu, 13 Aug 2026 08:44:11 +0000
Message-ID: <547070.rc3773781021@nixpkgs.nixlore.dev>
In-Reply-To: <547070.rc3769008220@nixpkgs.nixlore.dev>
References: <547070@nixpkgs.nixlore.dev> <547070.rc3769008220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547070#discussion_r3773781021
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
> @@ -29,32 +30,57 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
>      wrapProgram $out/bin/flycast --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
>    '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p "$out/Applications"
> +    mv "$out/bin/Flycast.app" "$out/Applications/"
> +    rm -rf "$out/include" "$out/lib" "$out/bin"

It's not needed practically, I added it to only keep the "Applications" folder in the outputs of Darwin builds.
