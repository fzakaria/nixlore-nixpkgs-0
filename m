From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 03 Jun 2026 18:46:35 +0000
Message-ID: <446307.c4615680198@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4615680198
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I updated my config.
flake.nix:
```nix
inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    crowdsec-module = {
      url = "github:TornaxO7/nixpkgs/crowdsec";
      flake = false;
    };
  };
host = {
          modules = [
            ./hosts/host.nix
            (
              { ... }:
              {
                disabledModules = [
                  "services/security/crowdsec.nix"
                ];
              }
            )
            "${crowdsec-module}/nixos/modules/services/security/crowdsec.nix"
            (
              { ... }:
              {
                _module.args.crowdsec-module = crowdsec-module;
              }
            )
          ];
```

host.nix:
```nix
let
  crowdsecPackage = import "${crowdsec-module}/pkgs/by-name/cr/crowdsec/package.nix" {
    inherit (pkgs)
      lib
      buildGoModule
      fetchFromGitHub
      installShellFiles
      makeWrapper
      ;
  };
in
...
crowdsec = {
        enable = true;
        package = crowdsecPackage;
... (like post before)
```
The build works, I saw that version 1.7.8 is build, but `crowdsec -version` shows 1.7.7. Also `cscli metrics` throws the same error.
`crowdsec-setup` is now happy, but I see `Jun 03 20:35:22 host crowdsec-setup[358]: level=warning msg="Ignoring file /etc/crowdsec/parsers/s02-enrich/igjh5813s7md7nkpfg5yx0mm4wq8kiyn-parsers-s02-enrich.yaml: lstat /nix/store/igjh5813s7md7nkpfg5yx0mm4wq8kiyn-parsers-s02-enrich.yaml: no such file or directory"`.
It's very complicated...
