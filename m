From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 23 Jun 2026 08:19:32 +0000
Message-ID: <531455.c4777179447@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#issuecomment-4777179447
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt For the container test: I could not reproduce this on my machine. Does this always happen?
It seems related to `_init_nspawn_environment`.

To debug this, can you run `nix-build ./nspawn-sandbox-probe.nix --no-out-link 2>&1 | tee probe.log` with this `nspawn-sandbox-probe.nix`:
```nix
{ pkgs ? import <nixpkgs> { } }:

pkgs.runCommand "nspawn-sandbox-probe"
  { requiredSystemFeatures = [ "uid-range" ]; }
  ''
    ls -la / /var 2>&1 || true
    mkdir -p /var
    ln -s /run /var/run
    touch $out
  ''
```
