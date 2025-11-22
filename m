From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.pymorphy3: 2.0.4 -> 2.0.6
Date: Sat, 22 Nov 2025 16:55:15 +0000
Message-ID: <454488.rc2553244423@nixpkgs.nixlore.dev>
In-Reply-To: <454488.rc2553228504@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev> <454488.rc2553228504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488#discussion_r2553244423
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymorphy3/default.nix b/pkgs/development/python-modules/pymorphy3/default.nix
> @@ -2,44 +2,54 @@
> [...]
>  
> -  optional-dependencies.CLI = [ click ];
> -
> -  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.CLI;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    click
> +  ];

> ++ lib.flatten (lib.attrValues optional-dependencies);

Thanks that's a good idea. I wanted to simplify things but I don't mind it to be that way.
