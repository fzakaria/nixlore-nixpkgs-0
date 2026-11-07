From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peazip: keep system backends when configuration is incomplete
Date: Sat, 07 Nov 2026 17:11:17 +0000
Message-ID: <560192.rc4502951518@nixpkgs.nixlore.dev>
In-Reply-To: <560192.patch.ee9820159e9b@nixpkgs.nixlore.dev>
References: <560192@nixpkgs.nixlore.dev> <560192.patch.ee9820159e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560192#discussion_r4502951518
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

`sys7zlin` is already set to `HSYSBIN` on line 25764 of peach.pas when HSYSBIN is greater than 0, which it is because it is patched to 2. going by the comment on the HSYSBIN constant, this should make it use the 7z executable in it's PATH.

but since you say this patch makes the test pass, there must be a bug in the source code, which should be reported to the peazip maintainer. we should not be patching this internal `sys7zlin` variable.
