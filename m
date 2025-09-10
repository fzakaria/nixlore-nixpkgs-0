From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytest-asyncio: fix python 3.10 build with backported asyncio runner
Date: Wed, 10 Sep 2025 00:07:26 +0000
Message-ID: <441246.rc2335135552@nixpkgs.nixlore.dev>
In-Reply-To: <441246.patch.db76b39ddd56@nixpkgs.nixlore.dev>
References: <441246@nixpkgs.nixlore.dev> <441246.patch.db76b39ddd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441246#discussion_r2335135552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1659,6 +1659,8 @@ self: super: with self; {
>  
>    backoff = callPackage ../development/python-modules/backoff { };
>  
> +  backports-asyncio-runner = callPackage ../development/python-modules/backports-asyncio-runner { };

```suggestion
  backports-asyncio-runner = if pythonAtLeast "3.11" then null else callPackage ../development/python-modules/backports-asyncio-runner { };
```
