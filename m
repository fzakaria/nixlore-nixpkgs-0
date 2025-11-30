From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mistral-common: exclude optional sentencepiece dependency on Darwin
Date: Sun, 30 Nov 2025 20:43:30 +0000
Message-ID: <466361.rc2574808975@nixpkgs.nixlore.dev>
In-Reply-To: <466361.patch.fd48e3904253@nixpkgs.nixlore.dev>
References: <466361@nixpkgs.nixlore.dev> <466361.patch.fd48e3904253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466361#discussion_r2574808975
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
> @@ -97,7 +98,8 @@ buildPythonPackage rec {
>      soundfile
>      soxr
>      uvicorn
> -  ];
> +  ]
> +  ++ lib.flatten (lib.attrValues optional-dependencies);

```suggestion
  ++ lib.concatAttrValues optional-dependencies;
```
https://github.com/NixOS/nixpkgs/pull/465847
