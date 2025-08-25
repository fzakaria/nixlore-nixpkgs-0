From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord: add equicord support; equicord: 2025-07-25 -> 2025-08-24
Date: Mon, 25 Aug 2025 11:05:27 +0000
Message-ID: <430391.r3150963085@nixpkgs.nixlore.dev>
In-Reply-To: <430391@nixpkgs.nixlore.dev>
References: <430391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430391#pullrequestreview-3150963085
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with
```nix
NIXPKGS_ALLOW_UNFREE=1 nix-build -E '
{ remote }:
let
  parts = builtins.split ":" remote;
  owner = builtins.elemAt parts 0;
  branch = builtins.elemAt parts 2;
  pkgs = import (fetchTarball {
    url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
  }) {};
in
  (pkgs.discord.override { withEquicord = true; })' --argstr "remote" "gepbird:discord-equicord-support";
```
and we both set, to have the assertion triggers:

https://github.com/user-attachments/assets/f23920ff-54f2-4b81-86d5-3fde9f8625b6

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
