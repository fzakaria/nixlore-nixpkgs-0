From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: nixos/modules/misc/nixpkgs.nix options with wrong defaultText
Date: Thu, 11 Sep 2025 03:14:05 +0000
Message-ID: <441860.c3277220176@nixpkgs.nixlore.dev>
In-Reply-To: <441860@nixpkgs.nixlore.dev>
References: <441860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441860#issuecomment-3277220176
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! `(import "${nixos}/../lib").lib` is already wrong, too - there is no `lib.lib`.

Anyway, `hostPlatform` doesn't have a default, and `localSystem` just uses `builtins.currentSystem`.

With the following `configuration.nix`:
```nix
{ modulesPath, ... }:
{
  imports = [ "${modulesPath}/profiles/minimal.nix" ];

  boot.loader.grub.enable = false;
  fileSystems."/".device = "nodev";
  system.stateVersion = "24.05";

  users = {
    mutableUsers = false;
    users.test = {
      password = "meow";
      isNormalUser = true;
      group = "wheel";
      createHome = true;
    };
  };
}
```
```console
$ nix eval --experimental-features 'flakes nix-command' --impure --expr 'with (import <nixpkgs/nixos> {}); options.nixpkgs.hostPlatform.definitionsWithLocations' \
-I nixos-config=$PWD/configuration.nix --json | nix-shell -p jq --run jq 2>/dev/null 
[]

$ nix eval --experimental-features 'flakes nix-command' --impure --expr 'with (import <nixpkgs/nixos> {}); options.nixpkgs.localSystem.definitionsWithLocations' \      
-I nixos-config=$PWD/configuration.nix --json | nix-shell -p jq --run jq 2>/dev/null
[
  {
    "file": "/nix/store/82jjjrn8mj0w9197qisc7vxbwfmxw751-source/nixos/lib/eval-config.nix",
    "value": "x86_64-linux"
  }
]
```
which comes from

https://github.com/NixOS/nixpkgs/blob/4569dc98fc9ad51e60880069b0fa3ba1149c25a8/nixos/lib/eval-config.nix#L12-L15

https://github.com/NixOS/nixpkgs/blob/4569dc98fc9ad51e60880069b0fa3ba1149c25a8/nixos/lib/eval-config.nix#L49-L56

https://github.com/NixOS/nixpkgs/blob/4569dc98fc9ad51e60880069b0fa3ba1149c25a8/nixos/modules/misc/nixpkgs.nix#L247-L249
