From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Wed, 20 May 2026 23:18:03 +0000
Message-ID: <520696.c4503411992@nixpkgs.nixlore.dev>
In-Reply-To: <520696@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#issuecomment-4503411992
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JPHutchins on the Nix side it surfaces as an `optional-dependencies` attribute on the package, with one list per extra (`serial`, `ble`, `udp`). Consumers concatenate the lists they want.

Ad-hoc Python environment (`nix-shell` / `nix run`):
```nix
# shell.nix
let pkgs = import <nixpkgs> { };
in pkgs.python3.withPackages (ps:
  [ ps.smpclient ]
  # pick only what you need; omit both for a pure embedded-Linux setup
  ++ ps.smpclient.optional-dependencies.serial
  ++ ps.smpclient.optional-dependencies.ble)
```
Inside another nixpkgs package (e.g. how `smpmgr` pulls in the full set, mirroring upstream's `smpclient[all]`):
```nix
dependencies = with python3Packages; [
  smpclient
] ++ lib.concatAttrValues smpclient.optional-dependencies;
```
