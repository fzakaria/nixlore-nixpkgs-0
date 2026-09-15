From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Tue, 15 Sep 2026 15:23:50 +0000
Message-ID: <553394.rc4017289043@nixpkgs.nixlore.dev>
In-Reply-To: <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4017289043
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -112,36 +117,43 @@ stdenv.mkDerivation rec {
> [...]
> +      rpi-awb-nn = false;
> +    }
> +    ++ [
> +      (lib.mesonBool "test" finalAttrs.finalPackage.doCheck)
> +
> +      # Avoid blanket -Werror to evade build failures on less
> +      # tested compilers.
> +      (lib.mesonBool "werror" false)

Personally, i have some distrust for disabling `werror` - errors/warnings exist for a reason, often hinting e.g. at security or portability issues. I'd *prefer* not disabling this, but i accept this exists and was simply refactored from the old form. I won't block on what is essentially just personal preference.
