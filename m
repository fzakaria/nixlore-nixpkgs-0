From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: fix testScript eval for functions without elipsis
Date: Sat, 21 Mar 2026 10:52:05 +0000
Message-ID: <501599.rc2969442872@nixpkgs.nixlore.dev>
In-Reply-To: <501599.rc2967273049@nixpkgs.nixlore.dev>
References: <501599@nixpkgs.nixlore.dev> <501599.rc2967273049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501599#discussion_r2969442872
X-GitHub-Login: Ma27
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

> We can't discern { nodes }: from { nodes, ... }:, so a warning is not possible.

ehh yeah right :/ 

Resolving.
