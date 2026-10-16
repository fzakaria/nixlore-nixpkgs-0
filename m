From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 4.8.6 -> 5.2.5, modernize, add Darwin support
Date: Fri, 16 Oct 2026 21:45:25 +0000
Message-ID: <574680.rc4299654772@nixpkgs.nixlore.dev>
In-Reply-To: <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev> <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680#discussion_r4299654772
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
> @@ -45,33 +45,54 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    mpv-unwrapped
>    ];
>  
>    cmakeFlags = [
>      (lib.cmakeBool "IS_DEVBUILD" false)
>      (lib.cmakeBool "ENABLE_ICU" true)
>      (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
> +    (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)

This should probably be in the first commit, you could set it to true explicitly or just `stdenv.hostPlatform.isLinux` is also fine since in that case it'll still apply.
