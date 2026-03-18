From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 15:41:43 +0000
Message-ID: <500971.rc2954397342@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2954187675@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2954187675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2954397342
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
> @@ -44,6 +44,10 @@ python3Packages.buildPythonApplication {
>      python3Packages.setuptools
>    ];
>  
> +  checkPhase = ''
> +    python3 test.py
> +  '';
> +

Can probably drop `unittest` and its `camelCase` `setUp`s altogether and use normal `assert`s and context managers. I'd prefer to see what possible moved into doctests too
