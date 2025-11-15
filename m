From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building Nix requires upgrading Nix
Date: Sat, 15 Nov 2025 13:50:07 +0000
Message-ID: <461925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461925
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an old machine with a fairly old NixOS installation. `nix --version` is:

```
nix (Nix) 2.12.0
```

Updating `nixpkgs` and then `nixos-rebuild` fails:

```
This version of Nixpkgs requires an implementation of Nix with the following features:
- `builtins.nixVersion` reports at least 2.18
```

The script is supposed to build new `nix` first and then evaluate the config, but apparently, building `nix` fails because that step already requires a newer `nix` version! This can be confirmed with the following steps:

```
$ nix --version
nix (Nix) 2.12.0
$ git clone https://github.com/nixos/nixpkgs
...
$ cd nixpkgs && git checkout unstable
$ nix run .#nix
error: evaluation aborted with the following error message:
This version of Nixpkgs requires an implementation of Nix with the following features:
- `builtins.nixVersion` reports at least 2.18
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461925
