From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qalculate-gtk: fixing mac integration
Date: Sun, 26 Apr 2026 06:57:44 +0000
Message-ID: <512556.rc3143116920@nixpkgs.nixlore.dev>
In-Reply-To: <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
References: <512556@nixpkgs.nixlore.dev> <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512556#discussion_r3143116920
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
> @@ -24,17 +25,27 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    hardeningDisable = [ "format" ];
>  
> +  # TODO: Remove this patch when updating to 5.11 (See https://github.com/Qalculate/qalculate-gtk/pull/705)
> +  patches = [
> +    ./mac-platform.patch

@philocalyst I meant that if upstream has fixed this maybe you could `fetchpatch` that patch?
