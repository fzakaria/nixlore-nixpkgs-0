From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Wed, 17 Sep 2025 11:12:39 +0000
Message-ID: <437972.rc2355163016@nixpkgs.nixlore.dev>
In-Reply-To: <437972.rc2347403194@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.rc2347403194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2355163016
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -274,6 +274,12 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
>          because `lib` itself is used to define `_module.args`, which
>          makes using `_module.args` to define it impossible.
>  
> +    -   *`onlyDefinesConfig`* Whether definitions of this type should
> +        always default to the `config` section of a module. In contrast to
> +        `shorthandOnlyDefinesConfig`, this applies to all definition values,
> +        including functions and paths. When a value is a function, it is invoked
> +        with the same arguments as the module itself.

Hmm, the original first part was indeed incorrect, thanks! What do you think about this version?
```suggestion
    -   *`onlyDefinesConfig`* Whether all module attributes are interpreted
        exclusively as `config` definitions.
        This is similar to `shorthandOnlyDefinesConfig`, but it applies to all
        option definition values, including [paths](https://nix.dev/manual/nix/latest/language/types.html#type-path) to modules and [functions](https://nix.dev/manual/nix/latest/language/types.html#type-function)
        that are invoked with module arguments.
```
