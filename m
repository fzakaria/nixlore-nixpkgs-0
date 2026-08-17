From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiconv: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 17 Aug 2026 12:56:53 +0000
Message-ID: <551472.rc3796528575@nixpkgs.nixlore.dev>
In-Reply-To: <551472.rc3796262592@nixpkgs.nixlore.dev>
References: <551472@nixpkgs.nixlore.dev> <551472.rc3796262592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551472#discussion_r3796528575
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
> @@ -10,13 +10,13 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "libiconv";
>    version = "1.19";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/libiconv/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-iN2WqMBGTsoUT8eRrmDNMc2O54Mh5nOX4l/AlcShmqY=";
> +    url = "mirror://gnu/libiconv/libiconf-${finalAttrs.version}.tar.gz";

Since this changes the output name, I would have expected this to break when you built.  Do you know why it didn't?  Something to do with CA?
