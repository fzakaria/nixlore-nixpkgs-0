From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaffer: init at 1.6.21.1
Date: Wed, 29 Jul 2026 20:02:25 +0000
Message-ID: <547180.rc3677683755@nixpkgs.nixlore.dev>
In-Reply-To: <547180.patch.131993664029@nixpkgs.nixlore.dev>
References: <547180@nixpkgs.nixlore.dev> <547180.patch.131993664029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547180#discussion_r3677683755
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaffer/package.nix b/pkgs/by-name/ga/gaffer/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gaffer";
> +  version = "1.6.21.1";
> +  src = fetchzip {
> +    url = "https://github.com/GafferHQ/gaffer/releases/download/${finalAttrs.version}/gaffer-${finalAttrs.version}-linux-gcc11.tar.gz";
> +    hash = "sha256-5F/LTCwRm/zzJfpn21cN6aYl56MJkWGDmVSdMRP99Ec=";
> +  };

you probably want `__structuredAttrs = true;` and `strictDeps = true;` below here

this is causing nixpkgs-vet to fail
