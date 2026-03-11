From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: move to by-name, refactor, fix #475835
Date: Wed, 11 Mar 2026 21:27:14 +0000
Message-ID: <498497.rc2921086193@nixpkgs.nixlore.dev>
In-Reply-To: <498497.rc2914152795@nixpkgs.nixlore.dev>
References: <498497@nixpkgs.nixlore.dev> <498497.rc2914152795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498497#discussion_r2921086193
X-GitHub-Login: kuruczgy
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

To be a bit more level-headed: is switching to the release tarball necessary for the fix? If yes, why? If no, why are we switching?

From https://rawtherapee.com/downloads/5.12/#news-relevant-to-package-maintainers :
> To get the source code, either clone from git or use the tarball from https://rawtherapee.com/shared/source/. Do not use the auto-generated GitHub release tarballs.

This sounds like what we were doing (cloning from git) is still endorsed by upstream.
