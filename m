From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acpi_call: install module through modules_install
Date: Wed, 21 Oct 2026 14:05:41 +0000
Message-ID: <575394.c6318068388@nixpkgs.nixlore.dev>
In-Reply-To: <575394@nixpkgs.nixlore.dev>
References: <575394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575394#issuecomment-6318068388
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so this didn't fix anything when I rebased it on nixos-unstable idk
check it out https://github.com/bohanubis/bohnixpkgs/tree/nixos-unstable-bohnixpkgs
maybe I am wrong I tried with 7_2 7_3 latest and testing
```nix
boot.kernelPackages = pkgs.linuxPackages_7_2;
  boot.extraModulePackages = with config.boot.kernelPackages; [ acpi_call ];
  boot.kernelModules = [ "acpi_call" ];
```
the input
```nix
    nixpkgs-test = {
      url = "github:bohanubis/bohnixpkgs?ref=nixos-unstable-bohnixpkgs";
    };
```
idk

i'll try rebasing to master maybe thats the problem
