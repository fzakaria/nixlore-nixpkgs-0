From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.20.1 -> 4.20.2
Date: Thu, 13 Nov 2025 20:46:45 +0000
Message-ID: <461356.rc2524885525@nixpkgs.nixlore.dev>
In-Reply-To: <461356.rc2524838894@nixpkgs.nixlore.dev>
References: <461356@nixpkgs.nixlore.dev> <461356.rc2524838894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461356#discussion_r2524885525
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -241,10 +201,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  src = fetchgit {
> -    url = "https://xenbits.xenproject.org/git-http/xen.git";
> -    rev = "08f043965a7b1047aabd6d81da6b031465f2d797";
> -    hash = "sha256-a4dIJBY5aeznXPoI8nSipMgimmww7ejoQ1GE28Gq13o=";
> +  src = fetchFromGitHub {
> +    owner = "xen-project";
> +    repo = "xen";
> +    tag = "RELEASE-${finalAttrs.version}";

> I don't mind immutable references (tags/immutable branches), the only thing I don't like is the finalAttrs usage here

We could just repeat the version string in `tag`. It's not pretty, and goes against DRY, but it'd avoid `finalAttrs`.
