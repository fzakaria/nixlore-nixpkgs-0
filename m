From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 03 Jun 2026 21:19:54 +0000
Message-ID: <446307.c4616808841@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4616808841
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Peronia

could you please replace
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
```
with
```nix
let
  crowdsecPackage = pkgs.callPackage "${crowdsec-module}/pkgs/by-name/cr/crowdsec/package.nix" {};
in
```
but I don't think that this going to change anything... (except for better readability and maintainability :D)

> but I see Jun 03 20:35:22 host crowdsec-setup[358]: level=warning msg="Ignoring file /etc/crowdsec/parsers/s02-enrich/igjh5813s7md7nkpfg5yx0mm4wq8kiyn-parsers-s02-enrich.yaml: lstat /nix/store/igjh5813s7md7nkpfg5yx0mm4wq8kiyn-parsers-s02-enrich.yaml: no such file or directory".

https://emojis.tornaxo7.de/monkaHmm.png hm... could you please try `systemd-tmpfiles --create` and look if the error persists?
If the issue is still there, could you please execute `systemd-tmpfiles --create --dry-run | grep crowdsec` and check if this enrich file is listed there?

Alternatively, here's my matrix tag: `@tornax:matrix.org` and feel free to contact me. I think it's better to debug this somewhere else than providing support in this PR.
