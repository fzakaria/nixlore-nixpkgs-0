From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] w3m: use /etc as the sysconfdir; nixos/w3m: init
Date: Tue, 01 Dec 2026 09:52:51 +0000
Message-ID: <595488.rc4752162784@nixpkgs.nixlore.dev>
In-Reply-To: <595488.rc4752126643@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev> <595488.rc4752126643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488#discussion_r4752162784
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/w3m.nix b/nixos/modules/programs/w3m.nix
> @@ -0,0 +1,54 @@
> [...]
> +  lib,
> +  ...
> +}:
> +
> +let
> +  cfg = config.programs.w3m;
> +
> +  settingsFormat = lib.generators.keyValue {

Maybe we should write a small NixOS test to ensure the w3m module is working:
```nix
{ lib, pkgs, ... }:

let
  page = pkgs.writeText "index.html" ''
    <html><body><h1>Hello w3m</h1></body></html>
  '';
in
{
  name = "w3m";
  meta.maintainers = with lib.maintainers; [
    anthonyroussel
    toastal
  ];

  nodes.machine = {
    programs.w3m = {
      enable = true;
      settings = {
        tabstop = 4;
        color = false;
        use_mouse = true;
      };
    };
  };

  testScript = ''
    machine.wait_for_unit("multi-user.target")

    with subtest("settings are written to /etc/w3m/config"):
        machine.succeed("grep -qx 'tabstop 4' /etc/w3m/config")
        machine.succeed("grep -qx 'color 0' /etc/w3m/config")
        machine.succeed("grep -qx 'use_mouse 1' /etc/w3m/config")

    with subtest("w3m reads /etc/w3m/config"):
        out = machine.succeed("w3m -dump ${page}")
        assert "Hello w3m" in out, out
  '';
}
```
What do you think?
