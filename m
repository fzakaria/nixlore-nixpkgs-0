From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.volvooncall: migrate to pyproject
Date: Mon, 15 Jun 2026 22:17:11 +0000
Message-ID: <532017.rc3416894432@nixpkgs.nixlore.dev>
In-Reply-To: <532017.patch.3c87485efdac@nixpkgs.nixlore.dev>
References: <532017@nixpkgs.nixlore.dev> <532017.patch.3c87485efdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532017#discussion_r3416894432
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
> @@ -52,17 +57,18 @@ buildPythonPackage rec {
>      mock
>      pytest-asyncio_0
>      pytestCheckHook
> -  ]
> -  ++ optional-dependencies.mqtt;
> +    amqtt
> +    certifi
> +  ];

```suggestion
  ++ finalAttrs.passthru.optional-dependencies.mqtt;
```
