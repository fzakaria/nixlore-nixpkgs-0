From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: 0.12.0 -> 0.13.0-unstable-2025-09-07
Date: Sun, 07 Sep 2025 11:40:02 +0000
Message-ID: <440897.rc2328646480@nixpkgs.nixlore.dev>
In-Reply-To: <440897.rc2328644893@nixpkgs.nixlore.dev>
References: <440897@nixpkgs.nixlore.dev> <440897.rc2328644893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440897#discussion_r2328646480
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -24,11 +24,16 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  # remove if updating to rust 1.85
>      substituteInPlace Cargo.toml \
>        --replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]' \
>        --replace-fail 'rust-version = "1.85"' ""
> +
> +  # remove when https://github.com/kxxt/tracexec/pull/109 is merged
> +    substituteInPlace about.toml \
> +      --replace-fail "GPL-2.0" 'GPL-2.0-or-later' \

Yeah, but in the cargo.toml, they use GPL-2.0-or-later, which causes build failure, and it makes sense to follow the same as cargo.toml, I think.
