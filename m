From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 14:44:55 +0000
Message-ID: <477789.rc2712895821@nixpkgs.nixlore.dev>
In-Reply-To: <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2712895821
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -88,54 +94,61 @@ stdenv.mkDerivation rec {
> [...]
> 
> -  # Resynthesis needs access to the Yosys binaries.
>    qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ yosys ]}" ];
> 
> -  # Upstream uses vendored package versions for some dependencies, so regression testing is prudent
> -  # to see if there are any breaking changes in unstable that should be vendored as well.
> -  doCheck = !stdenv.hostPlatform.isDarwin; # it seems to hang on darwin
> +  doCheck = !stdenv.hostPlatform.isDarwin;

Why would you remove the comment explaining why the tests are skipped on darwin?
