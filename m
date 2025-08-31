From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Sun, 31 Aug 2025 14:20:20 +0000
Message-ID: <434028.rc2312485055@nixpkgs.nixlore.dev>
In-Reply-To: <434028.rc2304812890@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.rc2304812890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2312485055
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

Hmm, okay. In that case maybe it's better to skip the wrapper and use the environment variable. It won't be quite right in cases where the wrapper does other things, but still better than now?
