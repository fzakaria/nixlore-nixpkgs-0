From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Thu, 28 Aug 2025 06:55:43 +0000
Message-ID: <434028.rc2306402700@nixpkgs.nixlore.dev>
In-Reply-To: <434028.rc2304812890@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.rc2304812890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2306402700
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -46,24 +52,50 @@ runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
> [...]
> +          lib.remove "out" package.outputs
> +        )}
> +      ''
> +    else if flavor == "clippy" then
> +      ''
> +        mkdir -p $out/bin
> +        prog=${package}/bin/clippy-driver extraFlagsVar=NIX_CLIPPY_DRIVERFLAGS \
> +            substituteAll ${./clippy-wrapper.sh} $out/bin/clippy-driver

Interesting. Do you know why?
