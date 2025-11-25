From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: use RUSTFLAGS instead of platform specific flags
Date: Tue, 25 Nov 2025 17:01:20 +0000
Message-ID: <464981.rc2560767290@nixpkgs.nixlore.dev>
In-Reply-To: <464981.rc2560717383@nixpkgs.nixlore.dev>
References: <464981@nixpkgs.nixlore.dev> <464981.rc2560717383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464981#discussion_r2560767290
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcosmicAppHook/libcosmic-app-hook.sh b/pkgs/by-name/li/libcosmicAppHook/libcosmic-app-hook.sh
> @@ -15,7 +15,11 @@ libcosmicAppVergenHook() {
> [...]
>  libcosmicAppLinkerArgsHook() {
>    # Force linking to certain libraries like libEGL, which are always dlopen()ed
> -  local flags="CARGO_TARGET_@cargoLinkerVar@_RUSTFLAGS"
> +  # local flags="CARGO_TARGET_@cargoLinkerVar@_RUSTFLAGS"
> +
> +  # Temporarily use this simpler solution, it should work for simple cross compilation
> +  # https://github.com/NixOS/nixpkgs/issues/464392
> +  local flags="RUSTFLAGS"

From a simple search, we can see that this is the only one in nixpkgs that uses platform-specific RUSTFLAGS, while others only use RUSTFLAGS:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libkrun/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/as/asusctl/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/al/alvr/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wo/woomer/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/veridian/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mi/miro/package.nix
