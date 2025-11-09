From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 09 Nov 2025 20:29:46 +0000
Message-ID: <442886.rc2508308314@nixpkgs.nixlore.dev>
In-Reply-To: <442886.rc2494697913@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev> <442886.rc2494697913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#discussion_r2508308314
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -1,12 +1,13 @@
>  {
>    configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>,
>    system ? builtins.currentSystem,
> +  specialArgs ? { },

Generally the pattern is either this combination
1. a module without any local dependencies injected `package = mkOption { }; # no default`, that kind of thing.
2. a file that combines the module with local dependencies `module = { imports = [ ./module.nix ]; package = package /* from local lexical scope */; }`. This can be `flake.nix` or something else.
3. all concrete configurations (e.g. `nixosConfigurations`) refer to (2) or may be defined in (2)

or
1. a "module" file that's really a function returning a module with `globalArgs: moduleArgs@{ options.package = ...; config.package = lib.mkOptionDefault globalArgs.package; }`
2. a file that calls `importApply` and is otherwise similar to the previous pattern
3. same

In both cases you produce modules that are fully self-contained and not dependent on any `specialArgs`, in the form of variables or attributes in file (2).
Scaling works in terms of evaluation, because you get memoization from (2).
Interesting module trees can still be declared in (2); not in (1), because a module in (1) can not know what other modules need in terms of dependencies. That's ok.
(Also I'd be wary of complex hierarchies, but that's a different story)
