From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20250718.0 -> 20251003.0
Date: Fri, 17 Oct 2025 14:53:33 +0000
Message-ID: <447690.rc2440294716@nixpkgs.nixlore.dev>
In-Reply-To: <447690.rc2404532716@nixpkgs.nixlore.dev>
References: <447690@nixpkgs.nixlore.dev> <447690.rc2404532716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447690#discussion_r2440294716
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

Hm, for me it links - and in general builds - without any issues.

Do you use the updated `opendht` package when building and what exactly are the link errors you are getting?
