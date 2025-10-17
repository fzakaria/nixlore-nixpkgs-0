From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20250718.0 -> 20251003.0
Date: Fri, 17 Oct 2025 18:03:46 +0000
Message-ID: <447690.rc2440775435@nixpkgs.nixlore.dev>
In-Reply-To: <447690.rc2404532716@nixpkgs.nixlore.dev>
References: <447690@nixpkgs.nixlore.dev> <447690.rc2404532716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447690#discussion_r2440775435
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

Yes, I built it with the updated opendht. If it builds for you, let's build the daemon as subdir? Upstream has switched to such approach.
