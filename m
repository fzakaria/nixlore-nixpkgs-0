From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: fix fibers on static builds
Date: Sun, 10 Aug 2025 11:25:00 +0000
Message-ID: <432323.rc2265239036@nixpkgs.nixlore.dev>
In-Reply-To: <432323.rc2265167443@nixpkgs.nixlore.dev>
References: <432323@nixpkgs.nixlore.dev> <432323.rc2265167443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432323#discussion_r2265239036
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
> @@ -40,12 +43,16 @@ clangStdenv.mkDerivation rec {
>      hash = "sha256-aDcn4bLZGq8915/NPPQsN5Jv8FRWd8cAspkG3078psc=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config

I feel like the other dependencies actually *should* be using pkg-config and work "by accident", so I think it's probably good to use in all cases.
