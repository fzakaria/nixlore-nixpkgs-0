From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Sun, 12 Jul 2026 09:19:50 +0000
Message-ID: <540720.rc3566021705@nixpkgs.nixlore.dev>
In-Reply-To: <540720.patch.8d4947042181@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev> <540720.patch.8d4947042181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#discussion_r3566021705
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

Just realized that there's no `namePrefix` (nor `removePythonPrefix` in `python3Packages`), and the documentation about `namePrefix` as a `buildPythonPackage` parameter is also wrong (there's no such parameter).

https://github.com/NixOS/nixpkgs/blob/ea3c357a82610d3fba62421c70002f42a0e6c9a9/doc/languages-frameworks/python.section.md?plain=1#L195

Is there a better way to write the custom `meta.problems.unsupportedPython.message`? Or should we provide an `extraDisabledMessage` parameter to append to the default message and avoid having to get the stripped name?
