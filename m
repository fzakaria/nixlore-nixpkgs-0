From: "benjumanji" <benjumanji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 09 Nov 2025 18:33:42 +0000
Message-ID: <442886.rc2508241449@nixpkgs.nixlore.dev>
In-Reply-To: <442886.rc2494697913@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev> <442886.rc2494697913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#discussion_r2508241449
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -1,12 +1,13 @@
>  {
>    configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>,
>    system ? builtins.currentSystem,
> +  specialArgs ? { },

@MattSturgeon thank you for taking the time to look at this! I have added your suggested warning to the commit.

EDIT: I guess ignore the below, I missed that this got merged. Ha!

As to the rest: I don't understand the motivation for comments like "prefer lexical scoping" or "declare an option" or "use `_module.args`". They don't solve the problem that motivates the PR, otherwise I wouldn't have made it. I think the PR is clear in it's motivating case (although apparently not :D). You can't use npins or similar to import a source, and assign that to any kind of ergonomic thing (option, _module.args) and import a module provided by that source without causing infrec. The only thing you can use is `specialArgs` (or manually plumb the argument everywhere, or reimport the npins directory everywhere, both of which are worse than what flakes happily allows you to do today). AFACIT using `importApply` doesn't solve this either.

I have pushed a small stupid repository here: https://github.com/benjumanji/nixos-smol. I want specifically to be able to write modules that look like https://github.com/benjumanji/nixos-smol/blob/master/indirection/nix-index-database/default.nix. I am totally open to any technique to produce the same outcome that skips `specialArgs` that doesn't involve manually plumbing sources around or reimporting them. That doesn't scale to larger, more interesting module trees. I can make my own fixed point using `haumea`, but I think there should be a nixpkgs "native" way to do this without patching or wrapping `./lib/eval-config.nix`.
