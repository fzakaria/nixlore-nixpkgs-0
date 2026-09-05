From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 2.4 -> 2.5.1
Date: Sat, 05 Sep 2026 23:14:41 +0000
Message-ID: <537027.rc3942358916@nixpkgs.nixlore.dev>
In-Reply-To: <537027.rc3942275552@nixpkgs.nixlore.dev>
References: <537027@nixpkgs.nixlore.dev> <537027.rc3942275552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537027#discussion_r3942358916
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shared-mime-info/package.nix b/pkgs/by-name/sh/shared-mime-info/package.nix
> @@ -24,10 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    hash = "sha256-5eyMkfSBUOD7p8woIYTgz5C/L8uQMXyr0fhL0l23VMA=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-FZFrsCYRyLSFWSOlAt+f6jUEVNy52plhEytu+0tFFvU=";
>    };
>  
> +  postPatch = ''
> +    ln -s ${xdgmime} subprojects/xdgmime
> +  '';

Works. CA derivation stays the same, thanks!
