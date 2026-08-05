From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.1.2 -> 1.2.2
Date: Wed, 05 Aug 2026 15:51:03 +0000
Message-ID: <529124.c5194042719@nixpkgs.nixlore.dev>
In-Reply-To: <529124@nixpkgs.nixlore.dev>
References: <529124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529124#issuecomment-5194042719
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because stable module is still using the old naming scheme, but you're overriding the package that the module uses to be something with the new naming scheme.

If you also want to update the module itself, not the package, do this instead:

```nix
let
  nixpkgs-from-pr = fetchTarball {
    # before copying, ensure the below revision hash is the latest in the PR
    url = "https://github.com/NixOS/nixpkgs/archive/0cbdc25b4df6051689052125cb550485f09dfb59.tar.gz";
    sha256 = "sha256:1791gf9cnsfkcfv2dg15yb4y5yb8nj8lzavm3j7a0c7x7h22cq35";
  };
in
{ pkgs, ... }:
{
  # ...
  disabledModules = [ "programs/throne.nix" ];
  imports = [ "${nixpkgs-from-pr}/nixos/modules/programs/throne.nix" ];

  programs.throne =
    let
      pkgs-from-pr = import nixpkgs-from-pr { inherit (pkgs.stdenv.hostPlatform) system; };
    in
    {
      enable = true;
      package = pkgs-from-pr.throne;
      # tunMode.enable = true; # if you need it
    };
  # ...
}
```

The difference is that I moved the `fetchTarball` part above the config, so that you can reference it in `imports = [ ... ]`


I *think* this is correct, but I'm always on unstable, so maybe I messed something up.
