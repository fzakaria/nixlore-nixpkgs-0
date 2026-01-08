From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.recolor: 3.1 -> 3.3
Date: Thu, 08 Jan 2026 07:02:10 +0000
Message-ID: <469101.r3638017015@nixpkgs.nixlore.dev>
In-Reply-To: <469101@nixpkgs.nixlore.dev>
References: <469101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469101#pullrequestreview-3638017015
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Tested with the [catppuccin mocha](https://github.com/AnKing-VIP/AnkiRecolor/blob/12e42fced11a12ad882930a0526ea10e5d6383fc/src/addon/themes/(dark)%20Catppuccin%20Mocha.json) theme:
```nix
# test.nix
{
  pkgs ? import ./. { },
  lib ? pkgs.lib,
}:
pkgs.anki.withAddons (
  with pkgs.ankiAddons;
  [
    (recolor.withConfig {
      config = lib.importJSON ./config.json;
    })
  ]
)
```
```shellSession
$ nix-build test.nix
$ ./result/bin/anki -b /tmp/anki
```
https://github.com/user-attachments/assets/bb738c99-39e9-47b2-af16-44dce6e5a0c4

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
