From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: fix tests on Darwin
Date: Sat, 01 Aug 2026 17:51:56 +0000
Message-ID: <548144.rc3696227744@nixpkgs.nixlore.dev>
In-Reply-To: <548144.patch.f6627ccab6f0@nixpkgs.nixlore.dev>
References: <548144@nixpkgs.nixlore.dev> <548144.patch.f6627ccab6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548144#discussion_r3696227744
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -131,6 +131,11 @@ buildPythonPackage (finalAttrs: {
>      "test_shared_libs_create_preserves_pip_args"
>    ];
>  
> +  # Keep long Darwin sandbox paths from wrapping literal test output.
> +  preCheck = ''

```suggestion
  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
```
