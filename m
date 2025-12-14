From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 14 Dec 2025 12:49:22 +0000
Message-ID: <468537.rc2617043881@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2617043881
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  unpacked = stdenv.mkDerivation (finalAttrs: {
> +    inherit version;
> +    pname = "hp-unified-linux-driver-unpacked";
> +
> +    src = fetchurl {
> +      url = "https://ftp.hp.com/pub/softlib/software13/printers/MFP170/uld-hp_V${version}.tar.gz";
> +      sha256 = "cebb9b7b6125e7406634bb9c2a98b01477d1e11d66c7c90474669de9927bc91d";

Currently SRI hashes are preferred, i.e. `hash = "sha256-...";` (see [here](https://github.com/NixOS/nixpkgs/blob/2fbfb1d73d239d2402a8fe03963e37aab15abe8b/doc/build-helpers/fetchers.chapter.md#inputs-sec-pkgs-fetchers-fetchurl-inputs) or [here](https://discourse.nixos.org/t/preferred-format-for-sha-256/50001))
