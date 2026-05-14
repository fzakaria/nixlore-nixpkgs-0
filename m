From: "Seikm" <Seikm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/systemd.nix: `systemd.mounts`: Unit names not properly derived
Date: Thu, 14 May 2026 21:56:15 +0000
Message-ID: <515270.c4455055928@nixpkgs.nixlore.dev>
In-Reply-To: <515270@nixpkgs.nixlore.dev>
References: <515270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515270#issuecomment-4455055928
X-GitHub-Login: Seikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having [a similar problem with `systemd.mounts` using impermanence for while now](https://github.com/nix-community/impermanence/issues/290). Today I decided to explore it a bit, and the problem is that the [`escapeSystemdPath` function inside `nixpkgs/nixos/lib/utils.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L105) isn't precise with how the original `systemd-escape` command works.

It fails to escape non-ASCII characters (since [`lib.strings.escapeC`](https://noogle.dev/f/lib/strings/escapeC) uses a [limited ASCII table](https://github.com/NixOS/nixpkgs/blob/master/lib/ascii-table.nix)) and different paths like yours. I don't have enough nix knowledge to fix the function, but I managed to create a VERY UGLY temporary workaround that's working for me:
```nix
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

let
  # Package that runs the original systemd-escape command and outputs its result to the file "output"
  systemdEscapePackage = pkgs.callPackage (
    {
      runCommandLocal,
      path ? throw "'path' must be specified",
    }:
    runCommandLocal "systemd-escape-path-${lib.hashString "md5" path}" { } ''
      mkdir -p $out
      ${lib.getExe' pkgs.systemd "systemd-escape"} -p ${lib.escapeShellArg path} > $out/output
    ''
  ) { };
in
{
  # Override the default utils module with a custom one that includes the custom escapeSystemdPath function
  _module.args.utils = lib.mkForce (
    ((import (inputs.nixpkgs + "/nixos/lib/utils.nix")) {
      inherit
        lib
        config
        pkgs
        ;
    })
    // {
      # Runs the command inside the systemdEscapePackage and returns its output with readFile and trim to remove newlines
      escapeSystemdPath =
        path:
        lib.trim (
          lib.readFile "${
            systemdEscapePackage.override {
              inherit path;
            }
          }/output"
        );
    }
  );
}
```
Basically we use the original `systemd-escape` command directly instead of the broken `utils.escapeSystemdPath`. Ugly and probably goes against the basic rules of NixOS, but it's the best I could do for now, I hope this bug gets fixed someday.

I'm not sure if I should create a new separated issue from this one, but the solution is the same.
