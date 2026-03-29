From: "aslibman" <aslibman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: genericize shell init for bat-extras packages
Date: Sun, 29 Mar 2026 23:48:35 +0000
Message-ID: <504544.rc3006968736@nixpkgs.nixlore.dev>
In-Reply-To: <504544.rc3006031285@nixpkgs.nixlore.dev>
References: <504544@nixpkgs.nixlore.dev> <504544.rc3006031285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504544#discussion_r3006968736
X-GitHub-Login: aslibman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
> @@ -112,17 +85,23 @@ in
> [...]
> -    programs = {
> -      bash = mkIf (!config.programs.fish.enable) {
> -        interactiveShellInit = shellInit "bash";
> +    programs =
> +      let
> +        shellInit =
> +          shell:
> +          concatMapStrings (pkg: if pkg ? shellInit then pkg.shellInit shell else "") cfg.extraPackages;

It's not immediately clear to me how to apply `or` here to simplify the logic, because `.shellInit` is invoked rather than just returned.

I guess I could do something like:
```suggestion
          concatMapStrings (pkg: (pkg.shellInit or (_: "")) shell) cfg.extraPacakages;
```

but it doesn't seem any more idiomatic.

I guess another approach is to make `pkg.shellInit` itself default to the function `(_: "")`, but the benefit of that also seems dubious vs. just keeping the conditional logic inline here.
