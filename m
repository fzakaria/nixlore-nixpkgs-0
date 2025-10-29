From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.submitit: fix build; 1.5.2 -> 1.5.3
Date: Wed, 29 Oct 2025 02:58:28 +0000
Message-ID: <455829.rc2471597844@nixpkgs.nixlore.dev>
In-Reply-To: <455829.patch.822c35fadb7c@nixpkgs.nixlore.dev>
References: <455829@nixpkgs.nixlore.dev> <455829.patch.822c35fadb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455829#discussion_r2471597844
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
> @@ -22,20 +22,18 @@ buildPythonPackage rec {
> [...]
>      typing-extensions
>    ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
>      # event_loop was removed in pytest-asyncio 1.x
>      pytest-asyncio_0
> +    setuptools

This belongs in `dependencies`:
https://github.com/facebookincubator/submitit/blob/1.5.3/submitit/core/plugins.py#L24
I opened https://github.com/facebookincubator/submitit/pull/1798.
