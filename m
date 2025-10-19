From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: pURL implementation - fix checkMeta
Date: Sun, 19 Oct 2025 09:46:10 +0000
Message-ID: <453291.c3419529437@nixpkgs.nixlore.dev>
In-Reply-To: <453291@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291#issuecomment-3419529437
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not fix all cases that broke due to the change, it still breaks on `cplex` for example.
> 
> ```
> error:
>        … while evaluating an expression to select 'drvPath' on it
>          at «internal»:1:552:
>        … while evaluating strict
>          at «internal»:1:552:
>        (stack trace truncated; use '--show-trace' to show the full trace)
> 
>        error: This nix expression requires that the cplex installer is already
>        downloaded to your machine. Get it from IBM:
>        https://www.ibm.com/support/pages/downloading-ibm-ilog-cplex-optimization-studio-2211
> 
>        Set `cplex.releasePath = /path/to/download;` in your
>        ~/.config/nixpkgs/config.nix for `nix-*` commands, or
>        `config.cplex.releasePath = /path/to/download;` in your
>        `configuration.nix` for NixOS.
> ```

fixed. even though it was advised in matrix that tryEval might not catch everything, it matches this exact case, so we should add it

```
nix-repl> legacyPackages.x86_64-linux.cplex.meta.identifiers
{
  cpeParts = { ... };
  possibleCPEs = [ ... ];
  purlParts = { ... };
  purls = [ ... ];
  v1 = { ... };
}

nix-repl> legacyPackages.x86_64-linux.cplex.meta
{
  available = true;
  broken = false;
  description = "Optimization solver for mathematical programming";
  homepage = "https://www.ibm.com/be-en/marketplace/ibm-ilog-cplex";
  identifiers = { ... };
  insecure = false;
  license = { ... };
  mainProgram = "cplex";
  maintainers = [ ... ];
  maintainersPosition = { ... };
  name = "cplex-22.11";
  outputsToInstall = [ ... ];
  platforms = [ ... ];
  position = "/nix/store/n5069qmzc6dfg8w1c6n0nzba60z3cai7-source/pkgs/applications/science/math/cplex/default.nix:175";
  sourceProvenance = [ ... ];
  unfree = true;
  unsupported = false;
}
```
