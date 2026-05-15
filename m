From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geoarrow-rust: init at 0.6.1
Date: Fri, 15 May 2026 08:35:03 +0000
Message-ID: <519849.rc3246919905@nixpkgs.nixlore.dev>
In-Reply-To: <519849.patch.9eabe4215e06@nixpkgs.nixlore.dev>
References: <519849@nixpkgs.nixlore.dev> <519849.patch.9eabe4215e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519849#discussion_r3246919905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-rust/default.nix b/pkgs/development/python-modules/geoarrow-rust/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      __structuredAttrs = true;
> +
> +      nativeBuildInputs = with rustPlatform; [
> +        cargoSetupHook
> +        maturinBuildHook
> +      ];
> +
> +      postPatch = ''

```suggestion
      # Fix version mismatch between python and rust package
      # https://github.com/geoarrow/geoarrow-rs/pull/1443
      postPatch = ''
```
(or something like that)
