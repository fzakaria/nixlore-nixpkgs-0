From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: move to by-name, refactor, fix #475835
Date: Tue, 10 Mar 2026 23:39:43 +0000
Message-ID: <498497.rc2915073261@nixpkgs.nixlore.dev>
In-Reply-To: <498497.rc2914152795@nixpkgs.nixlore.dev>
References: <498497@nixpkgs.nixlore.dev> <498497.rc2914152795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498497#discussion_r2915073261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
> @@ -39,17 +39,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "RawTherapee";
> -    repo = "RawTherapee";
> -    tag = finalAttrs.version;
> -    hash = "sha256-h8eWnw9I1R0l9WAI/DylsdA241qU9NhYGEPYz+JlE18=";
> +  src = fetchurl {
>      # The developers ask not to use the tarball from Github releases, see

We generally want to fetch the unmodified variant of the source code as we don't need pre done autotools files and we generally can avoid human errors in upstreams release archive creation process. Sometimes there are ninja releases where two more commits sneaked in to fix something or so. We do they same with pypi package if possible and generally I would not follow such advise unless there is a compeling reason like for home assistant the tarball contains translations which are not reproducible.
