From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Sun, 09 Aug 2026 16:12:48 +0000
Message-ID: <523622.c5232479553@nixpkgs.nixlore.dev>
In-Reply-To: <523622@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#issuecomment-5232479553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke evaluation for me which I verified by reverting the commit.

1st of all it seems like the merging is now no longer working for options that are not defined as seen by the trace:
```
 … while evaluating definitions from `/nix/store/jmygyv2gqy4lyc92x83p29ffh3sh45ax-source/nixos/modules/system/activation/top-level.nix':

 … while evaluating the option `boot.binfmt.registrations.aarch64-linux.fixBinary':

 (stack trace truncated; use '--show-trace' to show the full, detailed trace)

 error: The option `allowNonSource' is defined multiple times while it's expected to be unique.

 Definition values:
 - In `/nix/store/jmygyv2gqy4lyc92x83p29ffh3sh45ax-source/flake.nix': false
 - In `/nix/store/pkwwsr543r9qgirmlhbvqwkfinshc5ml-source/modules/base.nix': false
 Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

I first thought this might be 1 or 2 missing ones, but I am right now at 5.

Also, I use pkgs through ``pkgs._cuda.lib.allowUnfreeCudaPredicate`` which yielded this trace where I found no way to workaround this anymore:

```
       … while evaluating the module argument `pkgs' in ":anon-3:anon-1":

       … noting that argument `pkgs` is not externally provided, so querying `_module.args` instead, requiring `config`

       error: attribute 'pkgs' missing
       at /home/sandro/src/nixpkgs/lib/modules.nix:731:13:
          730|             "noting that argument `${name}` is not externally provided, so querying `_module.args` instead, requiring `config`"
          731|             config._module.args.${name}
             |             ^
          732|           )
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."magnesium".config.system.build.toplevel' --no-link --print-build-logs --show-trace --override-input nixpkgs /home/sandro/src/nixpkgs' returned non-zero exit status 1.
```
