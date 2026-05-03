From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Sun, 03 May 2026 10:18:44 +0000
Message-ID: <435781.c4365935185@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#issuecomment-4365935185
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 5e0a4d739ddd85e045e684a74660b6f8e0b9f705 `nixos/tests/installer: Support both stage 1 implementations` broke the eval of `linuxPackages.zfs_2_3.tests` in `master`:

```
$ nix-instantiate -A linuxPackages.zfs_2_3.tests
error:
       … while evaluating the attribute 'installer'
         at pkgs/os-specific/linux/zfs/2_3.nix:25:30:
           24|   // lib.optionalAttrs stdenv.isx86_64 {
           25|     inherit (nixosTests.zfs) installer;
             |                              ^
           26|   };

       … while evaluating a branch condition
         at nixos/tests/all-tests.nix:30:5:
           29|     val:
           30|     if isAttrs val then
             |     ^
           31|       if (val ? test) then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called without required argument 'systemdStage1'
       at nixos/tests/installer.nix:1:1:
            1| {
             | ^
            2|   system ? builtins.currentSystem,
```
