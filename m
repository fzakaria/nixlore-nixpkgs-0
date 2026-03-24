From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] R updates
Date: Tue, 24 Mar 2026 06:21:25 +0000
Message-ID: <500546.rc2979316444@nixpkgs.nixlore.dev>
In-Reply-To: <500546.rc2979313665@nixpkgs.nixlore.dev>
References: <500546@nixpkgs.nixlore.dev> <500546.rc2979313665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500546#discussion_r2979316444
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2253,6 +2253,14 @@ let
>        ];
>      });
>  
> +    waysign = old.waysign.overrideAttrs (attrs: {
> +      postPatch = "patchShebangs configure";
> +      nativeBuildInputs = attrs.nativeBuildInputs ++ [

Or implement nativebuildinputs properly. That's less easy
