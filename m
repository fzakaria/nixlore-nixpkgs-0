From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `readOnlyPkgs` Fails Due to lib.mkIf Definition in `hardware/facter/system.nix`
Date: Sat, 25 Oct 2025 07:11:23 +0000
Message-ID: <454884.c3446043103@nixpkgs.nixlore.dev>
In-Reply-To: <454884@nixpkgs.nixlore.dev>
References: <454884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454884#issuecomment-3446043103
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant This issue can be reproduced as minimal as this flake:

```nix
{
  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/642fae6c6a7fbd9b9a61e2d3fc849c99bb4d485a";
    };
  };

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.test = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        nixpkgs.nixosModules.readOnlyPkgs
        {
          nixpkgs.pkgs = nixpkgs.legacyPackages.x86_64-linux;
        }
      ];
    };
  };
}
```

Using the provided `flake.nix` above, do:

```
nix eval .#nixosConfigurations.test.config.system.build.toplevel.outPath --verbose -L
```

The error log is:

```
@ nix eval .#nixosConfigurations.test.config.system.build.toplevel.outPath --verbose -L
error:
       … while calling the 'seq' builtin
         at /nix/store/yrjd2r5qy9z23pc6xjkc7diy55r6ykcp-source/lib/modules.nix:361:18:
          360|         options = checked options;
          361|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          362|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/yrjd2r5qy9z23pc6xjkc7diy55r6ykcp-source/lib/modules.nix:297:9:
          296|       checkUnmatched =
          297|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |         ^
          298|           let

       … while evaluating the module argument `pkgs' in "/nix/store/yrjd2r5qy9z23pc6xjkc7diy55r6ykcp-source/nixos/modules/services/hardware/bluetooth.nix":

       … noting that argument `pkgs` is not externally provided, so querying `_module.args` instead, requiring `config`

       … while evaluating definitions from `/nix/store/yrjd2r5qy9z23pc6xjkc7diy55r6ykcp-source/nixos/modules/misc/nixpkgs/read-only.nix':

       … while evaluating the option `nixpkgs.hostPlatform':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `nixpkgs.hostPlatform' is read-only, but it's set multiple times. Definition values:
       - In `/nix/store/yrjd2r5qy9z23pc6xjkc7diy55r6ykcp-source/nixos/modules/misc/nixpkgs/read-only.nix':
           {
             aesSupport = false;
             androidNdkVersion = null;
             androidSdkVersion = null;
             avx2Support = false;
           ...
       - In `/nix/store/yrjd2r5qy9z23pc6xjkc7diy55r6ykcp-source/nixos/modules/hardware/facter/system.nix'
```
