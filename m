From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: fix fibers on static builds
Date: Sun, 10 Aug 2025 12:11:26 +0000
Message-ID: <432323.rc2265255930@nixpkgs.nixlore.dev>
In-Reply-To: <432323.patch.784852621a62@nixpkgs.nixlore.dev>
References: <432323@nixpkgs.nixlore.dev> <432323.patch.784852621a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432323#discussion_r2265255930
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
> @@ -40,12 +44,25 @@ clangStdenv.mkDerivation rec {
>      hash = "sha256-aDcn4bLZGq8915/NPPQsN5Jv8FRWd8cAspkG3078psc=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  patches = [
> +    # https://github.com/capnproto/capnproto/pull/2377
> +    (fetchpatch {
> +      url = "https://github.com/capnproto/capnproto/pull/2377/commits/f26dd335c8650a2f8ab7d6e4fb5dfc40ee6af618.patch";

This is prone to garbage collection. Merge needs to be awaited or the patch vendored.
