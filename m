From: "transgwender" <transgwender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixosTests: do not depend on nix by default
Date: Tue, 08 Sep 2026 03:37:58 +0000
Message-ID: <553728.c5578753796@nixpkgs.nixlore.dev>
In-Reply-To: <553728@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728#issuecomment-5578753796
X-GitHub-Login: transgwender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reposting my comment here: https://github.com/NixOS/nixpkgs/commit/4c9db6cedbb2db0d454c1434f9e65f27259240f6#r199475394

Hi, this change broke my configuration. I use the containers option containers.<name>.flake, which is mutually exclusive to .config and .path, so checking cfg.config.nix.enable breaks things. This should require a check to see if it exists first before checking it.

My container for reference:
```
{ lib, config, ... }: {
  containers.blahaj-bot = {
    autoStart = true;

    bindMounts = {
      "/var/lib/ferretdb" = {
        hostPath = "/data/blahaj-bot/db";
        isReadOnly = false;
      };
      
      "/etc/blahaj-bot/config" = {
        hostPath = "/run/agenix/blahaj-bot-config";
        isReadOnly = true;
      };
    };

    flake = "https://git.robotcowgirl.farm/transgwender/blahaj-bot/archive/main.tar.gz";
  };
}
```
And the error I get
```
error:
       … while calling the 'head' builtin
         at /nix/store/43gj3gbl5p5msbid9159j1fbm8piyl5a-source/lib/attrsets.nix:1729:13:
         1728|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1729|             head values
             |             ^
         1730|           else

       … while evaluating the attribute 'value'
         at /nix/store/43gj3gbl5p5msbid9159j1fbm8piyl5a-source/lib/modules.nix:1148:7:
         1147|     // {
         1148|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1149|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/43gj3gbl5p5msbid9159j1fbm8piyl5a-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `assertions':

       … while evaluating definitions from `/nix/store/43gj3gbl5p5msbid9159j1fbm8piyl5a-source/nixos/modules/virtualisation/nixos-containers.nix':

       … while evaluating the option `containers.blahaj-bot.config':

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `containers.blahaj-bot.config' was accessed but has no value defined. Try setting the option.
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/jasmine/.dotfiles/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
