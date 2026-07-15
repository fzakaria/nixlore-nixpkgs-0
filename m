From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Wed, 15 Jul 2026 09:45:21 +0000
Message-ID: <540720.rc3586174302@nixpkgs.nixlore.dev>
In-Reply-To: <540720.rc3566021705@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev> <540720.rc3566021705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#discussion_r3586174302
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

@mweinelt @MattSturgeon What do you think?

Here are some options I could think of:
- Append user-given message if presented.
  - Take the user-given message from the user-given `meta.problems.unsupportedPython.message`.
  - Take the user-given message from a new parameter named `extraDisabledMessage` or something like that.
- Overwrite the `meta.problems.unsupportedPython.message`.
- Respect what the user specifies in `meta.problems.unsupportedPython.message`
  - Facilitate name prefix removal
    - by passing `namePrefix` or `removePythonPrefix` as an `<pkg>.override` interface argument.
    - by passing `unprefixedName` or `passthru.unprefixedName` that users can reference as `finalAttrs.unprefixedName` or `finalAttrs.passthru.unprefixedName`.
  - Do nothing else and let users figure out a way to deal with the name prefix.
