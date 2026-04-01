From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: move to by-name, refactor, fix #475835
Date: Wed, 01 Apr 2026 22:04:20 +0000
Message-ID: <498497.rc3024891436@nixpkgs.nixlore.dev>
In-Reply-To: <498497.rc2914152795@nixpkgs.nixlore.dev>
References: <498497@nixpkgs.nixlore.dev> <498497.rc2914152795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498497#discussion_r3024891436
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

Ping on this, also @jcumming @2chilled
I still think we shouldn't needlessly expose ourselves to potential supply chain attacks
