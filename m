From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pizauth: 1.1.0 -> 1.1.1
Date: Thu, 22 Oct 2026 16:41:28 +0000
Message-ID: <577426.rc4350996418@nixpkgs.nixlore.dev>
In-Reply-To: <577426.patch.0be96de82ff4@nixpkgs.nixlore.dev>
References: <577426@nixpkgs.nixlore.dev> <577426.patch.0be96de82ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577426#discussion_r4350996418
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
> @@ -54,6 +41,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      make PREFIX=$out install ${lib.optionalString enableSystemd "install-systemd"}
>    '';
>  
> +  checkFlags = [
> +    # Probably a sandbox issue, see:
> +    # https://github.com/ltratt/pizauth/issues/108
> +    "--skip=token_renewal"
> +  ];

I still can't reproduce the failure on my end, but everything looks good to me.
