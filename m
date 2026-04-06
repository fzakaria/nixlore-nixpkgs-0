From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kermit: fix build
Date: Mon, 06 Apr 2026 07:27:53 +0000
Message-ID: <504607.rc3038379892@nixpkgs.nixlore.dev>
In-Reply-To: <504607.rc3038194455@nixpkgs.nixlore.dev>
References: <504607@nixpkgs.nixlore.dev> <504607.rc3038194455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504607#discussion_r3038379892
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kermit/package.nix b/pkgs/by-name/ke/kermit/package.nix
> @@ -1,51 +1,59 @@
> [...]
>    pname = "kermit";
>    version = "9.0.302";
>  
>    src = fetchurl {
> -    url = "ftp://ftp.kermitproject.org/kermit/archives/cku302.tar.gz";
> -    sha256 = "0487mh6s99ijqf1pfmbm302pa5i4pzmm8s439hdl1ffs5g8jqpqd";
> +    url = "ftp://ftp.kermitproject.org/kermit/archives/cku${lib.versions.patch finalAttrs.version}.tar.gz";
> +    sha256 = "sha256-DV8s0SvauUAbTINoVOu/JBZ1BRh1VXeDwzKmpA2sBxE=";

I see the use of `sha256` instead of `hash` for `fetchurl` a lot in Nixpkgs.  I know that we avoid using `sha256` for `fetchFromGitHub`, but what's the consensus here?
