From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Wed, 12 Aug 2026 13:27:17 +0000
Message-ID: <540737.rc3766816803@nixpkgs.nixlore.dev>
In-Reply-To: <540737.rc3759637328@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev> <540737.rc3759637328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#discussion_r3766816803
X-GitHub-Login: lucasew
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

Dropped the manual `version.py` patch. Kept `pyprojectVersionPatchHook` so `pyproject.toml` (still `0.1.0` upstream) is rewritten for dist-info/METADATA — build + tests pass with METADATA `0.85.3`.
