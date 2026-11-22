From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 22 Nov 2026 02:10:09 +0000
Message-ID: <502031.rc4656142892@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r4656142892
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -1,52 +1,96 @@
> [...]
> -python3.pkgs.buildPythonPackage (finalAttrs: {
> +let
> +  pythonPackages = python313Packages.overrideScope (
> +    final: prev: {
> +      # KRR requires Pydantic 1, which is incompatible with Python 3.14.
> +      # https://github.com/robusta-dev/krr/pull/512
> +      # https://github.com/pydantic/pydantic/pull/12263
> +      prometrix = prev.prometrix.override { pydantic = final.pydantic_1; };

```suggestion
      pydantic = final.pydantic_1;
```
