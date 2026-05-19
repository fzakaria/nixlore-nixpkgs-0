From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 14:03:48 +0000
Message-ID: <521761.rc3266905976@nixpkgs.nixlore.dev>
In-Reply-To: <521761.rc3266396513@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.rc3266396513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3266905976
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -63,30 +69,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.mesonEnable "install_freedesktop" stdenv.hostPlatform.isLinux)
> +    (lib.mesonEnable "install_macos_bundle" stdenv.hostPlatform.isDarwin)
> +    (lib.mesonEnable "install_relocatable" stdenv.hostPlatform.isDarwin)
> +    (lib.mesonEnable "shader_transpiler" stdenv.hostPlatform.isDarwin)
>      (lib.mesonEnable "shader_transpiler_dxbc" false)
>      (lib.mesonEnable "gamemode" gamemodeSupport)
>      (lib.mesonEnable "package_data" false)
> -    (lib.mesonEnable "vfs_zip" false)

Yeah this some of these things were stolen from the AUR package in a premature optimization move, so that's my fault.
