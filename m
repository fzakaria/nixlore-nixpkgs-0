From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20250718.0 -> 20251003.0
Date: Tue, 21 Oct 2025 15:09:03 +0000
Message-ID: <447690.rc2448708623@nixpkgs.nixlore.dev>
In-Reply-To: <447690.rc2404532716@nixpkgs.nixlore.dev>
References: <447690@nixpkgs.nixlore.dev> <447690.rc2404532716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447690#discussion_r2448708623
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jami/package.nix b/pkgs/by-name/ja/jami/package.nix
> @@ -284,7 +294,11 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals withWebengine [ qtwebengine ]
>    );
>  
> -  cmakeFlags = lib.optionals (!withWebengine) [ "-DWITH_WEBENGINE=false" ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "JAMICORE_AS_SUBDIR" false)

Ah, I see.

Not building the daemon as a subdir was quite intentional, since building it as a subdir leads to the exact linking issues you noticed.
Debugging these issues with the daemon feels like significantly more effort than just building it separately is.

If it helps, [arch is also doing it this way for packaging](https://gitlab.archlinux.org/archlinux/packaging/packages/jami-qt/-/blob/main/PKGBUILD?ref_type=heads#L69).
