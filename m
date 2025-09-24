From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 16:42:53 +0000
Message-ID: <444470.rc2376398759@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2376035716@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2376035716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2376398759
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  bison,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "cocom";
> +  version = "0.996";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/cocom/cocom-${version}.tar.gz";

I've been warned off doing this sort of thing, because it doesn't change the hash.  Depending on the fetcher you can end up getting the old version without any obvious failure.
