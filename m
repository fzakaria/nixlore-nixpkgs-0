From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ta-lib: 0.4.0 -> 0.6.4, python3Packages.ta-lib: init at 0.6.8
Date: Thu, 28 May 2026 08:58:05 +0000
Message-ID: <488412.rc3316550812@nixpkgs.nixlore.dev>
In-Reply-To: <488412.patch.16afd644f6f1@nixpkgs.nixlore.dev>
References: <488412@nixpkgs.nixlore.dev> <488412.patch.16afd644f6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488412#discussion_r3316550812
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ta-lib/default.nix b/pkgs/development/python-modules/ta-lib/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    setuptools
> +    wheel
> +    cython
> +  ];
> +
> +  env = {
> +    TA_INCLUDE_PATH = "${taLib}/include";
> +    TA_LIBRARY_PATH = "${taLib}/lib";

```suggestion
    TA_INCLUDE_PATH = "${lib.getDev taLib}/include";
    TA_LIBRARY_PATH = "${lib.getLib taLib}/lib";
```
