From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `readOnlyPkgs` Fails Due to lib.mkIf Definition in `hardware/facter/system.nix`
Date: Thu, 23 Oct 2025 21:22:03 +0000
Message-ID: <454884.c3439256758@nixpkgs.nixlore.dev>
In-Reply-To: <454884@nixpkgs.nixlore.dev>
References: <454884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454884#issuecomment-3439256758
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> config.hardware.facter.report.system is what controls that, it only sets if config.hardware.facter.reportPath is non-null (it's null by default). What is the actual error? Can you repro with a minimal config?

my config has no facter anywhere, I am not defining it, not touching it.  as soon as facter was introduced into nixpkgs code base, I got this error and adding disabledModules = [ "hardware/facter/system.nix" ];  to configuration it solves the problem. 

Uncommeting  `disabledModules = [ "hardware/facter/system.nix" ];` and I get this error during `nixos-rebuild boot --flake .#`
```nix
error:
       … while calling the 'seq' builtin
         at /nix/store/1x1iny7zajm1lgmiqqh6xgq4k6mgd4s1-source/lib/modules.nix:361:18:
          360|         options = checked options;
          361|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          362|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/1x1iny7zajm1lgmiqqh6xgq4k6mgd4s1-source/lib/modules.nix:297:9:
          296|       checkUnmatched =
          297|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |         ^
          298|           let

       … while evaluating the module argument `pkgs' in "/nix/store/1x1iny7zajm1lgmiqqh6xgq4k6mgd4s1-source/nixos/modules/services/hardware/bluetooth.nix":

       … noting that argument `pkgs` is not externally provided, so querying `_module.args` instead, requiring `config`

       … while evaluating definitions from `/nix/store/1x1iny7zajm1lgmiqqh6xgq4k6mgd4s1-source/nixos/modules/misc/nixpkgs/read-only.nix':

       … while evaluating the option `nixpkgs.hostPlatform':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `nixpkgs.hostPlatform' is read-only, but it's set multiple times. Definition values:
       - In `/nix/store/1x1iny7zajm1lgmiqqh6xgq4k6mgd4s1-source/nixos/modules/misc/nixpkgs/read-only.nix':
           {
             aesSupport = false;
             androidNdkVersion = null;
             androidSdkVersion = null;
             avx2Support = false;
           ...
       - In `/nix/store/1x1iny7zajm1lgmiqqh6xgq4k6mgd4s1-source/nixos/modules/hardware/facter/system.nix'
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."eldritch".config.system.build.nixos-rebuild' --no-link' returned non-zero exit status 1.
```

I initalize nixpkgs like this with flake-parts

```nix
nixpkgs.pkgs = withSystem system ({ pkgs, ... }: pkgs);
```
 
```nix
{ inputs, ... }:
{
  perSystem =
    { system, ... }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = with inputs; [
          nixpkgs-wayland.overlay
          chaotic.overlays.cache-friendly
          emacs-overlay.overlays.default
        ];
      };

    };
}
```

```nix
 imports = [ inputs.nixpkgs.nixosModules.readOnlyPkgs ];
```

the rebuild works just  fine as long as facter module is disabled, so facter is definitely doing something without me referring to it anywhere.

i also opened this issue in the nix-facter repo https://github.com/nix-community/nixos-facter/issues/219
