From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sat, 17 Jan 2026 13:43:44 +0000
Message-ID: <481022.rc2701120028@nixpkgs.nixlore.dev>
In-Reply-To: <481022.patch.cbc9766a69bd@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev> <481022.patch.cbc9766a69bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#discussion_r2701120028
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
> @@ -26,16 +31,27 @@ mkKdeDerivation {
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      wayland
>      wayland-protocols
>      libfakekey
>    ];
>  
> -  extraCmakeFlags = [
> +  extraCmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [

if we are changing this anyway, I suggest `lib.cmakeFeature`
