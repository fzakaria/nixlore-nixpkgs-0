From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geoarrow-rust: init at 0.6.1
Date: Fri, 15 May 2026 01:01:28 +0000
Message-ID: <519849.rc3245163211@nixpkgs.nixlore.dev>
In-Reply-To: <519849.rc3244894484@nixpkgs.nixlore.dev>
References: <519849@nixpkgs.nixlore.dev> <519849.rc3244894484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519849#discussion_r3245163211
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-rust/default.nix b/pkgs/development/python-modules/geoarrow-rust/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      nativeBuildInputs = with rustPlatform; [
> +        cargoSetupHook
> +        maturinBuildHook
> +      ];
> +
> +      postPatch = ''
> +        chmod -R +w ../..
> +        substituteInPlace ../Cargo.toml --replace-fail 'version = "0.6.1"' 'version = "${version}"'

Thanks @GaetanLepage !

I have submitted a [PR](https://github.com/geoarrow/geoarrow-rs/pull/1443#issue-4450403457)
