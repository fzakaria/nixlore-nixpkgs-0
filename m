From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: 1.7.3 -> 1.7.4
Date: Mon, 07 Dec 2026 18:05:10 +0000
Message-ID: <598451.rc4829806020@nixpkgs.nixlore.dev>
In-Reply-To: <598451.patch.9d3c83b5814a@nixpkgs.nixlore.dev>
References: <598451@nixpkgs.nixlore.dev> <598451.patch.9d3c83b5814a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598451#discussion_r4829806020
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -53,7 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    # patching unix_chkpwd is required as the nix store entry does not have the necessary bits
> +  # .tarball-version / .release-date is used in pkg-config and manpages, and would otherwise
> +  # show as "${finalAttrs.version}.0.0", failing the pkg-config version check passthru
>    postPatch = ''
> +    echo '${finalAttrs.version}' > .tarball-version

I'd rather patch out `+ '.0.0'` from `meson.build` so that we check whether our version corresponds to the src's.
