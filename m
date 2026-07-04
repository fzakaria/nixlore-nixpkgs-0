From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: Remove __allowFileset option
Date: Sat, 04 Jul 2026 10:33:25 +0000
Message-ID: <538311.rc3522996652@nixpkgs.nixlore.dev>
In-Reply-To: <538311.rc3522919449@nixpkgs.nixlore.dev>
References: <538311@nixpkgs.nixlore.dev> <538311.rc3522919449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538311#discussion_r3522996652
X-GitHub-Login: MattSturgeon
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

> Feels hacky to me. It's very not obvious that it works, I had to work out both cases `args ? __allowFileset == true` and `args ? __allowFileset == false` in my head to make sure that this indeed works. I also had to check in repl that `->` is indeed conditionally lazy in it's right argument.

This reads more as unfamiliarity with the `->` (logical implication) operator and Nix expression laziness. I don't follow how it implies any "hackiness".

Remember, `a -> b` is the same as `!a || b`, and `assertMsg` itself is simply:
```nix
assertMsg = pred: msg: pred || throw msg;
```

`lib.throwIf x` is probably the _most_ obvious & readable way to express this, but that requires restructuring the assertion to wrap something, which isn't worth it here.

`x -> throw` read in English is "x implies throw", which seems perfectly understandable to me and has the side-benefit of not relying on any function calls. It's also a common pattern you'll run into elsewhere in Nix code.

---

For extra context on `assertMsg` use in core parts of Nixpkgs, see https://github.com/NixOS/nixpkgs/issues/523851. In this case it's not blocking, as this only gets evaluated once per instantiation, so isn't performance critical.
