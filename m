From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shader-slang: 2025.21.1 -> 2025.22, add test for creating executables
Date: Thu, 13 Nov 2025 08:47:44 +0000
Message-ID: <460184.rc2522372646@nixpkgs.nixlore.dev>
In-Reply-To: <460184.rc2520832024@nixpkgs.nixlore.dev>
References: <460184@nixpkgs.nixlore.dev> <460184.rc2520832024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460184#discussion_r2522372646
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -119,9 +129,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          }
> +          EOF
> +
> +          ${lib.getExe finalAttrs.finalPackage} hello.slang -target executable -o hello
> +          ./hello | grep "Hello, world!"
> +
> +          touch $out
> +        '';

In general, if caching the intermediary artifacts are not of any interest (which is unlikely for a test like this), there is no need to have it be split in separate derivations.
