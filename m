From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixosTests: do not depend on nix by default
Date: Tue, 18 Aug 2026 00:33:02 +0000
Message-ID: <553728.rc3799952427@nixpkgs.nixlore.dev>
In-Reply-To: <553728.patch.4c9db6cedbb2@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev> <553728.patch.4c9db6cedbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728#discussion_r3799952427
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -994,7 +999,10 @@ in
>            mapper =
>              name: cfg:
>              optional (cfg.networkNamespace != null && (cfg.privateNetwork || cfg.interfaces != [ ]))
> -              "containers.${name}.networkNamespace is mutally exclusive to containers.${name}.privateNetwork and containers.${name}.interfaces.";
> +              "containers.${name}.networkNamespace is mutally exclusive to containers.${name}.privateNetwork and containers.${name}.interfaces."
> +            ++
> +              optional (cfg.config.nix.enable && cfg.config.nix.daemon.enable && !config.nix.daemon.enable)
> +                "${options.containers}.${strings.escapeNixIdentifier name} requires a Nix daemon but the host does not provided it, as option ${options.nix.daemon.enable} is disabled";

I was a little unsure whether containers in in-tree NixOS tests should need to do `nix.enable = false`, or whether we should have some sort of

```nix
conatainers.*.nix.enable = mkDefault false;
```
we put in the test harness.

@roberth tells me he very much thinks the above is a bad idea and I defer to his judgement as I haven't used this stuff as much.

In any event, in my view this warning here *dramatically* lowers the stakes. If there was no warning, new NixOS VM tests of NixOS containers would presumably forget to disable, and the Nix reverse closure would creep back up. With the warning, however, users will presumably do the correct thing (usually disable inside, very rarely enable outside) and all will be well. Yes, there is some boilerplate, but I am *far* less concerned about that than the big reverse closure coming back.
