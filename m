From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fff-nvim: init at 0-unstable-2025-10-18
Date: Sun, 19 Oct 2025 20:06:51 +0000
Message-ID: <453501.rc2443469840@nixpkgs.nixlore.dev>
In-Reply-To: <453501.rc2443363206@nixpkgs.nixlore.dev>
References: <453501@nixpkgs.nixlore.dev> <453501.rc2443363206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453501#discussion_r2443469840
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  fff-nvim-lib = rustPlatform.buildRustPackage {
> +    pname = "fff-nvim-lib";
> +    inherit version src;
> +
> +    postPatch = ''
> +      substituteInPlace $cargoDepsCopy/neo_frizbee*/src/lib.rs \
> +        --replace-fail "#![feature(avx512_target_feature)]" ""
> +    '';

I had an error, but maybe adding `RUSTC_BOOTSTRAP = 1` solved it.
Opened https://github.com/NixOS/nixpkgs/pull/453602.
