From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 03:16:36 +0000
Message-ID: <523179.rc3408946784@nixpkgs.nixlore.dev>
In-Reply-To: <523179.rc3408608094@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.rc3408608094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408946784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
> @@ -34,11 +34,17 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
>    ];
>  
> +  disabledTestPaths = [
> +    # all tests fail with:
> +    #  aiohttp.client_exceptions.ClientConnectorDNSError: Cannot connect to host node:11000 ssl:default [Could not contact DNS servers]
> +    "tests/test_player.py"
> +  ];

I have no idea how to run this https://github.com/LouisChrist/pyblu/blob/9290247f06508aaf4af29b6be52dfb75e41582a2/tasks.py#L121-L123. uv cannot be run in the build sandbox that easily and the python files have no main to be able to run it with just python.
