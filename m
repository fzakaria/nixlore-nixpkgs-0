From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxmatcheq: fix build
Date: Tue, 28 Oct 2025 13:39:19 +0000
Message-ID: <455874.rc2469617529@nixpkgs.nixlore.dev>
In-Reply-To: <455874.patch.18042df49653@nixpkgs.nixlore.dev>
References: <455874@nixpkgs.nixlore.dev> <455874.patch.18042df49653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455874#discussion_r2469617529
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
> @@ -33,10 +39,10 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://github.com/brummer10/GxMatchEQ.lv2";
>      description = "Matching Equalizer to apply EQ curve from one source to another source";
> -    maintainers = [ maintainers.magnetophon ];
> -    license = licenses.gpl3;
> +    maintainers = with lib.maintainers; [ magnetophon ];
> +    license = lib.licenses.gpl3;

This change too should be decoupled.
