From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: 1.2.1 -> 2.0.0
Date: Wed, 10 Jun 2026 13:59:07 +0000
Message-ID: <529863.rc3388916939@nixpkgs.nixlore.dev>
In-Reply-To: <529863.patch.0da502fd0210@nixpkgs.nixlore.dev>
References: <529863@nixpkgs.nixlore.dev> <529863.patch.0da502fd0210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529863#discussion_r3388916939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
> @@ -30,6 +30,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          "-headerpad_max_install_names"
>        ]
>      );
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
> +    # https://github.com/microsoft/edit/releases/tag/v2.0.0
> +    # see section 'Additonal notes to Building & Packaging
> +    EDIT_CFG_ICUUC_SONAME = "${lib.getLib icu}/lib/libicuuc.so.76";

Can we get the number 76 from the package or pin it to avoid silent breakages?
