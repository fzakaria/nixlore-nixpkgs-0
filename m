From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: Remove __allowFileset option
Date: Sat, 04 Jul 2026 10:06:04 +0000
Message-ID: <538311.rc3522968482@nixpkgs.nixlore.dev>
In-Reply-To: <538311.rc3522919449@nixpkgs.nixlore.dev>
References: <538311@nixpkgs.nixlore.dev> <538311.rc3522919449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538311#discussion_r3522968482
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

Feels hacky to me. It's very not obvious that it works, I had to work out both cases `args ? __allowFileset == true` and `args ? __allowFileset == false` in my head to make sure that this indeed works. I also had to check in repl that `->` is indeed conditionally lazy in it's right argument.

~~Btw, it would also work the same with `with` instead of `assert`. Apparently nix accepts primitve values in `with` expression.~~ nvm, it doesn't work, `with` expression is being lazily evaluated only when nix cannot resolve name of the variable in the inner scope
