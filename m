From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udiskie: 2.6.2 -> 2.7.0
Date: Sat, 01 Aug 2026 13:45:08 +0000
Message-ID: <547865.rc3695724014@nixpkgs.nixlore.dev>
In-Reply-To: <547865.rc3695679159@nixpkgs.nixlore.dev>
References: <547865@nixpkgs.nixlore.dev> <547865.rc3695679159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547865#discussion_r3695724014
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
> @@ -84,9 +87,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    ];
>  
> -  passthru.tests.version = testers.testVersion {
> -    package = udiskie;
> -  };
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

Both are fine. I like separating the Python tests from the rest but there's no good reason.
