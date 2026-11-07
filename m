From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peazip: keep system backends when configuration is incomplete
Date: Sat, 07 Nov 2026 17:13:25 +0000
Message-ID: <560192.rc4502961233@nixpkgs.nixlore.dev>
In-Reply-To: <560192.rc4502951518@nixpkgs.nixlore.dev>
References: <560192@nixpkgs.nixlore.dev> <560192.rc4502951518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560192#discussion_r4502961233
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
> @@ -36,7 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      # set it to use compression programs from $PATH
> -    substituteInPlace dev/peach.pas --replace-fail "  HSYSBIN       = 0;" "  HSYSBIN       = 2;"
> +    substituteInPlace dev/peach.pas \
> +      --replace-fail "  HSYSBIN       = 0;" "  HSYSBIN       = 2;" \
> +      --replace-fail "sys7zlin:=0;" "sys7zlin:=HSYSBIN;"

> When conf.txt ends before the [use system 7z] line, PeaZip stops reading it before the HSYSBIN override runs, so sys7zlin keeps its default of 0 and PeaZip looks for bundled backends under res/bin, which this package doesn't ship. Every backend dispatches on sys7zlin, so this isn't specific to 7z.

yeah, this is a bug!
