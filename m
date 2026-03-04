From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 16:00:41 +0000
Message-ID: <496253.rc2884635888@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2884635888
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -61,94 +66,26 @@ rustPlatform.buildRustPackage (
> [...]
> +    name = "helix";
> +    inherit (helix-unwrapped) version meta;
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    buildCommand = ''
> +      mkdir -p $out/bin
> +      ln -s ${helix-unwrapped}/share $out/share
> +      makeWrapper ${helix-unwrapped}/bin/hx $out/bin/hx --set HELIX_RUNTIME ${runtimeDir}

If you prefer you can use `lib.getExe helix-unwrapped` instead of `${helix-unwrapped}/bin/hx`
