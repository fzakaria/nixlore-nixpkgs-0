From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virter: add dnsmasq to PATH & install shell completions
Date: Sat, 04 Oct 2025 19:53:57 +0000
Message-ID: <448588.rc2404149077@nixpkgs.nixlore.dev>
In-Reply-To: <448588.patch.5300ad5cb464@nixpkgs.nixlore.dev>
References: <448588@nixpkgs.nixlore.dev> <448588.patch.5300ad5cb464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448588#discussion_r2404149077
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virter/package.nix b/pkgs/by-name/vi/virter/package.nix
> @@ -25,6 +30,30 @@ buildGoModule rec {
> [...]
> +  ''
> +  + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
> +    let
> +      emulator = stdenv.hostPlatform.emulator buildPackages;
> +    in
> +    ''
> +      # Ensure virter successfully creates $HOME/.config/virter/virter.toml on first run
> +      export HOME="$(mktemp -d)"

The current paradigm is to use `writableTmpDirAsHomeHook` instead, by adding it to `nativeBuildInputs`.
