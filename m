From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Sun, 14 Sep 2025 15:47:45 +0000
Message-ID: <437972.rc2347403194@nixpkgs.nixlore.dev>
In-Reply-To: <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2347403194
X-GitHub-Login: roberth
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

The use of _definitions_ was a bit confusing to me here, and I wasn't sure whether it referred to the "outermost" context (definitions which happen to be modules because we're talking about `submodule`) or the inner context, definitions in `config`.
I think we can reframe this as interpreting the _module attributes_ differently. To be precise, we're interpreting differently the attributes that would _take the place of_ the module attributes, but I think that's unnecessary precision that makes it more confusing again.
Anyway, here's what I came up with as an alternative description.

```suggestion
    -   *`onlyDefinesConfig`* Whether all module attributes are interpreted
        exclusively as `config` definitions.
        This is similar to `shorthandOnlyDefinesConfig`, but applies to all module
        attributes, including those that occur in function bodies and module files.
        Module arguments are still available and behave as usual.        
```
