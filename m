From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20250718.0 -> 20251003.0
Date: Tue, 21 Oct 2025 15:21:04 +0000
Message-ID: <447690.rc2448746268@nixpkgs.nixlore.dev>
In-Reply-To: <447690.rc2404532716@nixpkgs.nixlore.dev>
References: <447690@nixpkgs.nixlore.dev> <447690.rc2404532716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447690#discussion_r2448746268
X-GitHub-Login: linsui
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

Hmmm, maybe it's an upstream issue.
