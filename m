From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lix: cannot use overlay with lixPackageSets.git.lix
Date: Fri, 14 Nov 2025 02:52:48 +0000
Message-ID: <461447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461447
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this example from https://lix.systems/add-to-config/, Advanced usage

```nix
{ pkgs, ... }:
{
  nixpkgs.overlays = [ (final: prev: {
    inherit (prev.lixPackageSets.stable)
      nix-update
  }) ];

  nix.package = pkgs.lixPackageSets.git.lix;
}
```

I get

```sh
┃        error: infinite recursion encountered
┃        at /nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source/pkgs/tools/package-management/lix/default.nix:135:24:
┃           134|
┃           135|           nix-update = nix-update.override {
┃              |                        ^
┃           136|             nix = self.lix;
```

cc @emilazy @alois31

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461447
