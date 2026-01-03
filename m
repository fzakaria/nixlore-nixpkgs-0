From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trayer: Fix compilation bug for new gcc
Date: Sat, 03 Jan 2026 10:34:04 +0000
Message-ID: <476210.rc2658852233@nixpkgs.nixlore.dev>
In-Reply-To: <476210.rc2658775656@nixpkgs.nixlore.dev>
References: <476210@nixpkgs.nixlore.dev> <476210.rc2658775656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476210#discussion_r2658852233
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trayer/package.nix b/pkgs/by-name/tr/trayer/package.nix
> @@ -22,6 +23,15 @@ stdenv.mkDerivation rec {
>      patchShebangs configure
>    '';
>  
> +  patches = [
> +    # Adding missing arg in function decleration
> +    (fetchpatch {
> +      name = "fix_function_dec.patch";
> +      url = "https://gitweb.gentoo.org/repo/gentoo.git/tree/x11-misc/trayer-srg/files/trayer-srg-1.1.8-fix-define.patch";

Ah ok, this is to fix the file at its current point right?
