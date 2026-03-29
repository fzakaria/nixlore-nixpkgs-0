From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcdreforged: fix build
Date: Sun, 29 Mar 2026 06:22:29 +0000
Message-ID: <504572.rc3005780206@nixpkgs.nixlore.dev>
In-Reply-To: <504572.rc3005758113@nixpkgs.nixlore.dev>
References: <504572@nixpkgs.nixlore.dev> <504572.rc3005758113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504572#discussion_r3005780206
X-GitHub-Login: yzhou216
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

The reason that I prefer `substituteInPlace` with `--replace-fail` is because we can know when to remove it when we bump the version of the package.  Let's keep this conversation unresolved, I would like to hear more opinions from others.
