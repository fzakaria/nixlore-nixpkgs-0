From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: nixpkgs.config.replaceStdenv with `pkgs.withCFlags [] pkgs.stdenv` infinite recursion
Date: Mon, 11 May 2026 01:20:14 +0000
Message-ID: <518901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518901
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If (!) I understand `pkgs.withCFlags` correctly, the following should be a NOP, right?
```nix
{ pkgs, modulesPath, lib, ... }:
{
  environment.systemPackages = with pkgs; [ ripgrep valgrind git ];
  nix.settings.experimental-features = "nix-command flakes";

  # The line below shouldn't change anything? Is that right?
  nixpkgs.config.replaceStdenv = { pkgs }: pkgs.withCFlags [  ] pkgs.stdenv;
}
```
I try to build this on a VM but when I add that last line, I get:
```command
$ nixos-rebuild build
building the system configuration...
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
error:
       … while calling the 'head' builtin
         at /nix/store/mrlm1ylvfj4k87ga0cmki3rd6yb0q7r4-nixpkgs-25.11/nixpkgs/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/mrlm1ylvfj4k87ga0cmki3rd6yb0q7r4-nixpkgs-25.11/nixpkgs/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/mrlm1ylvfj4k87ga0cmki3rd6yb0q7r4-nixpkgs-25.11/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/mrlm1ylvfj4k87ga0cmki3rd6yb0q7r4-nixpkgs-25.11/nixpkgs/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/mrlm1ylvfj4k87ga0cmki3rd6yb0q7r4-nixpkgs-25.11/nixpkgs/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/mrlm1ylvfj4k87ga0cmki3rd6yb0q7r4-nixpkgs-25.11/nixpkgs/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: stack overflow; max-call-depth exceeded
       at /nix/store/mrlm1ylvfj4k87ga0cmki3rd6yb0q7r4-nixpkgs-25.11/nixpkgs/lib/fixed-points.nix:514:17:
          513|       let
          514|         fPrev = f prev;
             |                 ^
          515|       in
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel' returned non-zero exit status 1.
```
Am I holding it wrong?

This is with nix-channel nixos set to nixos-25.11, today (may 10 2026)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518901
