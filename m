From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] treewide: prepare Rust packages for structuredAttrs by putting RUSTFLAGS in env
Date: Wed, 07 Jan 2026 16:23:12 +0000
Message-ID: <475545.rc2669124455@nixpkgs.nixlore.dev>
In-Reply-To: <475545.patch.5132f55921dc@nixpkgs.nixlore.dev>
References: <475545@nixpkgs.nixlore.dev> <475545.patch.5132f55921dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475545#discussion_r2669124455
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -78,18 +78,19 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    "-lwayland-client"
> -    "-lxkbcommon"
> -    "-Wl,--pop-state"
> -  ];
> -
>    cargoBuildFlags = [
> -    "--exclude alvr_xtask"
> +    "--exclude=alvr_xtask"

Is this required and/or was it incorrect before?
