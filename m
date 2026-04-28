From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Tue, 28 Apr 2026 20:50:56 +0000
Message-ID: <509697.rc3157102164@nixpkgs.nixlore.dev>
In-Reply-To: <509697.rc3153660406@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.rc3153660406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3157102164
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -922,7 +930,12 @@ let
>            }
>          );
>  
> -        inherit passthru overrideAttrs;
> +        devShell = stdenvDevShell {
> +          # TODO bring `finalPackage` into scope here.
> +          drv = overrideAttrs (o: { });

Alright, I changed it to just pass `drvAttrs` and removed the extra `removeAttrs` functions. No longer introducing modified attrs into `finalAttrs`.
