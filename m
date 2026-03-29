From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcdreforged: fix build
Date: Sun, 29 Mar 2026 06:13:03 +0000
Message-ID: <504572.rc3005772818@nixpkgs.nixlore.dev>
In-Reply-To: <504572.rc3005758113@nixpkgs.nixlore.dev>
References: <504572@nixpkgs.nixlore.dev> <504572.rc3005758113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504572#discussion_r3005772818
X-GitHub-Login: Moraxyc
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

> I like the idea of `pythonRelaxDeps`, but if the upstream bumps the version, does it automatically fail?

Actually, no. But we could try removing it in the next version bump to see if it's safe to do so.
