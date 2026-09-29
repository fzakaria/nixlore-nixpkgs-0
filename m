From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Tue, 29 Sep 2026 15:07:01 +0000
Message-ID: <540720.rc4135035534@nixpkgs.nixlore.dev>
In-Reply-To: <540720.rc3566021705@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev> <540720.rc3566021705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#discussion_r4135035534
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -198,6 +198,50 @@ following are specific to `buildPythonPackage`:
> [...]
>    ```
>  
> +  One can also choose to mark a package with `meta.problems.unsupportedPython` providing a custom `message` and optional `urls`:
> +
> +  ```nix
> +  {
> +    lib,
> +    namePrefix,

I realised that `namePrefix` is essentially `${python.libPrefix}-`. Let's use `python.libPrefix`.
