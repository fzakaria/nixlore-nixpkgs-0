From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Migrate to stestrCheckHook
Date: Wed, 05 Aug 2026 13:33:04 +0000
Message-ID: <549305.rc3720984971@nixpkgs.nixlore.dev>
In-Reply-To: <549305.rc3720790001@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev> <549305.rc3720790001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305#discussion_r3720984971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cliff/tests.nix b/pkgs/development/python-modules/cliff/tests.nix
> @@ -23,11 +23,17 @@ buildPythonPackage {
> [...]
>      testscenarios
>    ];
>  
> -  checkPhase = ''
> -    stestr run
> -  '';
> +  # Incompatible with the cmd2 version in nixpkgs (Cmd.completenames removed);
> +  # fixed upstream in cliff 4.15.0.

https://github.com/NixOS/nixpkgs/pull/549532
