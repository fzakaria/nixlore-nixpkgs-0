From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytest-asyncio: fix python 3.10 build with backported asyncio runner
Date: Sat, 13 Sep 2025 16:35:48 +0000
Message-ID: <441246.rc2346827030@nixpkgs.nixlore.dev>
In-Reply-To: <441246.patch.a45b1f58a30b@nixpkgs.nixlore.dev>
References: <441246@nixpkgs.nixlore.dev> <441246.patch.a45b1f58a30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441246#discussion_r2346827030
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
> @@ -27,6 +29,9 @@ buildPythonPackage rec {
>    build-system = [ setuptools-scm ];
>  
>    buildInputs = [ pytest ];
> +  dependencies = lib.optional (!python.pythonAtLeast "3.11") [

```suggestion
  dependencies = [
```
since it's `null` otherwise
Also, there is `pythonOlder` and no need for `python.`
