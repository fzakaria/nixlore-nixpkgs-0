From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Tue, 03 Nov 2026 04:45:07 +0000
Message-ID: <582387.c6595674233@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6595674233
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> side-note: I'm finding that such inlining, specializations and micro-optimizations might be better in Nixpkgs than trying to shoe-horn them into generic Nix evaluator. But it also makes Nixpkgs more unwieldy and complicated.

Sure - but there are functions like `applyModuleArgs` that we can't write performantly with CppNix as it stands:
```nix
  applyModuleArgs =
    args@{ config, ... }:
    key: f:
    let
      # Module arguments are resolved in a strict manner when attribute set
      # deconstruction is used.  As the arguments are now defined with the
      # config._module.args option, the strictness used on the attribute
      # set argument would cause an infinite loop, if the result of the
      # option is given as argument.
      #
      # To work-around the strictness issue on the deconstruction of the
      # attributes set argument, we create a new attribute set which is
      # constructed to satisfy the expected set of attributes.  Thus calling
      # a module will resolve strictly the attributes used as argument but
      # not their values.  The values are forwarding the result of the
      # evaluation of the option.
      extraArgs = mapAttrs (
        name: _:
        addErrorContext ''while evaluating the module argument `${name}' in "${key}":'' (
          args.${name} or (addErrorContext
            "noting that argument `${name}` is not externally provided, so querying `_module.args` instead, requiring `config`"
            config._module.args.${name}
          )
        )
      ) (functionArgs f);

      # Note: we append in the opposite order such that we can add an error
      # context on the explicit arguments of "args" too. This update
      # operator is used to make the "args@{ ... }: with args.lib;" notation
      # works.
    in
    f (args // extraArgs);
```
This function consistently pops up at the top when I profile, and something like https://github.com/NixOS/nix/issues/9159 would go a long way. The same is true for new builtins, like https://github.com/NixOS/nix/issues/11888, or faster parsing (just parsing `haskell-modules` ends up as a meaningful percentage of eval).
