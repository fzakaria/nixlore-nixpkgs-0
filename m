From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Tue, 11 Aug 2026 16:05:03 +0000
Message-ID: <540737.rc3759637328@nixpkgs.nixlore.dev>
In-Reply-To: <540737.patch.796d9b532da6@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev> <540737.patch.796d9b532da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#discussion_r3759637328
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet-cli/default.nix b/pkgs/development/python-modules/flet-cli/default.nix
> @@ -21,22 +25,34 @@ buildPythonPackage rec {
> [...]
> +    "chardet"
>      "qrcode"
>      "watchdog"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace src/flet_cli/version.py \
> +      --replace-fail 'version = ""' 'version = "${version}"'

If you do this (which is right), is `pyprojectVersionPatchHook` still necessary?
