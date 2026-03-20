From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 12:28:19 +0000
Message-ID: <500971.rc2965505185@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2954187675@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2954187675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2965505185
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

> don't see the advantage in adding a context manager around all test cases if that is what you mean.

So as to get rid of `setUp`/`tearDown` and have the environment described where the test is
