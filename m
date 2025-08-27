From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Wed, 27 Aug 2025 17:33:16 +0000
Message-ID: <434028.rc2304811538@nixpkgs.nixlore.dev>
In-Reply-To: <434028.r3161023333@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.r3161023333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2304811538
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -46,24 +52,50 @@ runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
> [...]
> +        prog=${package}/bin/rustdoc extraFlagsVar=NIX_RUSTDOCFLAGS \
> +            substituteAll ${./rustc-wrapper.sh} $out/bin/rustdoc
> +        chmod +x $out/bin/{rustc,rustdoc}
> +        ${lib.concatMapStrings (output: "ln -s ${package.${output}} \$${output}\n") (
> +          lib.remove "out" package.outputs
> +        )}
> +      ''
> +    else if flavor == "clippy" then

I'd like to see these deduplicated further. The clippy-specific PATH wrap shouldn't be in here (do we need it at all given we didn't have it before?), but we could loop through all of `rustc rustdoc clippy-driver` and wrap each one that exists.
