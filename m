From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 20:16:36 +0000
Message-ID: <540530.rc3668880614@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3668499719@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3668499719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3668880614
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,94 @@
> [...]
> +    };
> +  };
> +
> +  config =
> +    let
> +      user = config.services.greetd.settings.default_session.user;
> +      group =
> +        if config.users.users.${user}.group != "" then config.users.users.${user}.group else "greeter";

unfortunately not, it doesn't catch missing attributes:
```
nix-repl> builtins.tryEval ({ }.foo)
error:
       … while calling the 'tryEval' builtin
         at «string»:1:1:
            1| builtins.tryEval ({ }.foo)
             | ^

       error: attribute 'foo' missing
       at «string»:1:19:
            1| builtins.tryEval ({ }.foo)
             |                   ^

nix-repl> builtins.tryEval (throw "nope")
{
  success = false;
  value = false;
}
```
but even if it did, if we used tryEval and the expression threw some other unrelated error than just the user being missing it would handle that in the same way which isn't ideal
