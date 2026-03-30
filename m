From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcdreforged: fix build
Date: Mon, 30 Mar 2026 07:44:55 +0000
Message-ID: <504572.rc3008105271@nixpkgs.nixlore.dev>
In-Reply-To: <504572.rc3005758113@nixpkgs.nixlore.dev>
References: <504572@nixpkgs.nixlore.dev> <504572.rc3005758113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504572#discussion_r3008105271
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
> @@ -38,28 +37,41 @@ buildPythonPackage rec {
> [...]
>      versionCheckHook
>    ];
> 
> -  passthru.updateScript = nix-update-script { };
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace-fail 'ruamel.yaml~=0.17,<0.19' 'ruamel.yaml==${ruamel-yaml.version}'
> +  '';

The reason for us to ignore/relax upstream requirements is to find a balance between compatibility and maintenance.  We always want to satisfy those requirements because the upstream authors know best what versions will work, but due to maintenance difficulties we simply can't always have all versions of all packages.  So for those not worthy of that much efforts we simply relax them.

One should treat patches to dependency specifications as workarounds or compromises, and as a result it should not be used blindly.
