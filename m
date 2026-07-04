From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: Remove __allowFileset option
Date: Sat, 04 Jul 2026 11:13:16 +0000
Message-ID: <538311.rc3523051049@nixpkgs.nixlore.dev>
In-Reply-To: <538311.rc3522919449@nixpkgs.nixlore.dev>
References: <538311@nixpkgs.nixlore.dev> <538311.rc3522919449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538311#discussion_r3523051049
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -68,31 +64,16 @@ in
>    ...
>  }@args:
>  
> +assert lib.assertMsg (
> +  !args ? __allowFileset
> +) "__allowFileset option was removed as it's no longer neeed, please remove it.";

But it's not `x -> throw`. It's `assert x -> throw`. So when thinking about it, I also had to analyze it like that in my head:

If `x = false`, then `throw` won't be evaluated. Also the result of `x -> throw` will be `true`, so `assert true` will also pass.

It would be better if nix had some kind of sequencing operator, like r.g. OCaml (https://ocaml.org/docs/mutability-imperative-control-flow#semicolon), but I don't think that exists in Nix. If it did, we could just write `x -> throw "";` (assuming the syntax from OCaml) instead of `assert x -> throw "";`.
