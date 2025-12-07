From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Sun, 07 Dec 2025 07:00:39 +0000
Message-ID: <466876.rc2596115628@nixpkgs.nixlore.dev>
In-Reply-To: <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev> <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876#discussion_r2596115628
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-hid-bpf/package.nix b/pkgs/by-name/ud/udev-hid-bpf/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  pkg-config,
> +  python3,
> +  python3Packages,
> +  rustPlatform,
> +  systemd,
> +  zlib,
> +}:
> +rustPlatform.buildRustPackage rec {

This is a meson project, not a cargo one, even though it contains a cargo project.

See <https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#rust-package-built-with-meson-rust-package-built-with-meson>. This should fix a bunch of the hacks you have below with `buildPhase` and whatever
