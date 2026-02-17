From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 21:06:52 +0000
Message-ID: <469865.rc2819091814@nixpkgs.nixlore.dev>
In-Reply-To: <469865.rc2818946350@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev> <469865.rc2818946350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#discussion_r2819091814
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -33,7 +34,7 @@
>  
>  buildPythonApplication rec {

You suggestion doesn't seem to work with `buildPythonApplication`:

```
path '/home/jan/devel/nixpkgs/pkgs/development/tools/devpi-server' does not contain a 'flake.nix', searching up
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/l6lr89nlb98afj0mvqak7dppjl54csxq-source/lib/customisation.nix:317:7:
          316|     if missingArgs == { } then
          317|       makeOverridable f allArgs
             |       ^
          318|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /nix/store/l6lr89nlb98afj0mvqak7dppjl54csxq-source/lib/customisation.nix:182:7:
          181|       in
          182|       if isAttrs result then
             |       ^
          183|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a function: «lambda @ /nix/store/l6lr89nlb98afj0mvqak7dppjl54csxq-source/pkgs/development/tools/devpi-server/default.nix:35:25»
```

Even if I don't make any use of `finalAttrs` and hardcode the values, I get this error @mana-byte (see latest commit: [3076097](https://github.com/NixOS/nixpkgs/commit/47c1bdb9b316))

Also your linked thread seems to recommend not to nitpick one over the other and doesn't seem to make a definite recommendation. How do you want me to proceed?
