From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 08:42:10 +0000
Message-ID: <496253.rc2888535942@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2888535942
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (
> +  finalAttrs:
> +  let
> +    runtimeDir = runCommand "helix-runtime" { } ''
> +      cp -r --no-preserve=mode ${finalAttrs.src}/runtime $out
> +      rm -rf $out/grammars $out/queries

Can't you directly copy the needed directories instead of copying and then removing?
