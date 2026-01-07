From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_openrgb:_0.9_=E2=86=92_1.0rc2?=
Date: Wed, 07 Jan 2026 20:59:01 +0000
Message-ID: <477198.rc2670056892@nixpkgs.nixlore.dev>
In-Reply-To: <477198.patch.e8bb6bb879d6@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev> <477198.patch.e8bb6bb879d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198#discussion_r2670056892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -57,11 +67,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
>    qmakeFlags = [
> -    "QT_TOOL.lrelease.binary=${lib.getDev kdePackages.qttools}/bin/lrelease"
> +    "QT_TOOL.lrelease.binary=${lib.getDev qt6Packages.qttools}/bin/lrelease"
>    ];
>  
>    passthru.withPlugins =

For plugins to work, we need to update withPlugins as the default path for them changed.

I used in the for in loop ``$out/lib/openrgb/plugins/*;`` instead of ``$out/lib/*;`` which worked for me.
