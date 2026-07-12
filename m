From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: python3Packages.sqlalchemy<2.0 EOL
Date: Sun, 12 Jul 2026 16:31:52 +0000
Message-ID: <541099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541099
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following https://github.com/NixOS/nixpkgs/pull/540310#issuecomment-4951745453, we should deprecate all EOL versions of SQLAlchemy. You can find an overview [on the download page of SQLAlchemy](https://www.sqlalchemy.org/download.html#relstatus). For nixpkgs, this means dropping the following packages:

- `python313Packages.sqlalchemy_1_3`
- `python313Packages.sqlalchemy_1_4`
- `python314Packages.sqlalchemy_1_3`
- `python314Packages.sqlalchemy_1_4`

A quick `rg sqlalchemy_1_` yields these direct dependents:

- `sqlalchemy_1_3`
  - [x] [`maubot`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/maubot/default.nix) https://github.com/NixOS/nixpkgs/pull/541202
  - [x] [`szurubooru.server`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/web-apps/szurubooru/server.nix) https://github.com/NixOS/nixpkgs/pull/543999
- `sqlalchemy_1_4`
  - [x] [`androguard`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/androguard/default.nix) #509582
  - [x] [`basicswap`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ba/basicswap/package.nix) #544209
  - [x] [`codechecker`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/co/codechecker/package.nix) https://github.com/NixOS/nixpkgs/pull/535237
  - [x] [`diffoscope`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/di/diffoscope/package.nix) #509582
  - [x] [`fdroidserver`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/fd/fdroidserver/package.nix) #509582
  - [ ] [`irrd`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ir/irrd/package.nix) Upstream issue: irrdnet/irrd#1107
  - [x] [`pacu`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pa/pacu/package.nix) https://github.com/NixOS/nixpkgs/pull/543083
  - [x] [`pyca`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/py/pyca/package.nix) https://github.com/NixOS/nixpkgs/pull/547677
  - [x] [`pyfa`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/py/pyfa/package.nix) https://github.com/NixOS/nixpkgs/pull/565982
  - [x] [`quark-engine`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/qu/quark-engine/package.nix) #509582
  - [x] [`szurubooru.server`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/web-apps/szurubooru/server.nix) https://github.com/NixOS/nixpkgs/pull/532402 #554949

We should at least mark these insecure for the next release (26.11) if these drops are not done yet by then.

See also #528120, cc @pbsds

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541099
