From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 16:45:06 +0000
Message-ID: <444470.rc2376403439@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2376035716@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2376035716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2376403439
X-GitHub-Login: RossComputerGuy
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

Nowadays, you get a warning if you try and override the version without overriding the source. We're still recommending/requiring people to not use `rec`.
