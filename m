From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: fix testScript eval for functions without elipsis
Date: Fri, 20 Mar 2026 12:45:45 +0000
Message-ID: <501599.rc2965580928@nixpkgs.nixlore.dev>
In-Reply-To: <501599.patch.00f5ae0602cb@nixpkgs.nixlore.dev>
References: <501599@nixpkgs.nixlore.dev> <501599.patch.00f5ae0602cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501599#discussion_r2965580928
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/testScript.nix b/nixos/lib/testing/testScript.nix
> @@ -14,6 +14,13 @@ in
>    options = {
>      testScript = mkOption {
>        type = either str (functionTo str);
> +      apply =
> +        v:
> +        if lib.isFunction v then
> +          # Only pass args the testScript function expects.
> +          args: v (builtins.intersectAttrs (lib.functionArgs v) args)

Non blocking: This wouldn't work for functions that only take a positional parameter:

```
nix-repl> lib.functionArgs (args: 42)
{ }

nix-repl> lib.functionArgs ({}: 42)
{ }
```

Does nix provide some mechanism to detect such a difference?
