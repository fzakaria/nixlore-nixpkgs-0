From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitrokey: 0.4.2 -> 0.5.0
Date: Wed, 30 Sep 2026 19:19:36 +0000
Message-ID: <568396.rc4148424430@nixpkgs.nixlore.dev>
In-Reply-To: <568396.rc4139211411@nixpkgs.nixlore.dev>
References: <568396@nixpkgs.nixlore.dev> <568396.rc4139211411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568396#discussion_r4148424430
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
> @@ -43,6 +44,12 @@ buildPythonPackage rec {
> [...]
> +  optional-dependencies = {
> +    ccid = [
> +      pyscard
> +    ];
> +  };
> +
>    # no tests
>    doCheck = false;

I'm trying to [upstream a fix](https://github.com/Nitrokey/nitrokey-sdk-py/pull/156) (rename the offending 2 functions), but I don't know if it will be accepted. We can use pytestCheckHook if we apply the patch. Otherwise I am out of ideas.

edit: upstream merged already, I adopted the new commit id from the main branch instead of from my fork/from the PR.
