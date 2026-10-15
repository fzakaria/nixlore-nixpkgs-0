From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iotop: build failure at ensure-wrapper-integrity
Date: Thu, 15 Oct 2026 23:06:54 +0000
Message-ID: <574638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574638
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.iotop.enable = true` now causes a build failure, as of

- #570085

```console
$ nix build --impure --expr '(import ./nixos { configuration = { boot.loader.grub.enable = false; fileSystems."/".fsType = "tmpfs"; programs.iotop.enable = true; system.stateVersion = "26.11"; }; }).config.system.build.toplevel'
error: Cannot build '/nix/store/zgjb50hhbb3f2iaznfqx9qbxjxvks3vm-ensure-wrapper-integrity.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8gac63crd564f9c29d0rrca319y1x0si-ensure-wrapper-integrity
       Last 4 log lines:
       > Checking that Nix store paths of all wrapped programs exist and are ELF executables... FAIL
       > The target executable /nix/store/2p1h395majnl3wwd2rlq0r2szsajh9ck-iotop-0.6/bin/iotop is not an ELF! This is a security risk.
       > Script wrappers (e.g. bash or python) are commonly susceptible to dangerous env var injections.
       > 
       For full logs, run:
         nix log /nix/store/zgjb50hhbb3f2iaznfqx9qbxjxvks3vm-ensure-wrapper-integrity.drv
❌ 
error: Cannot build '/nix/store/qhb757ww102v7zsdsgmg1bh6j6gcix2k-nixos-system-nixos-26.11pre-git.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hbfwn7nk6d2jb6wgx0ik3nwjny4wai6k-nixos-system-nixos-26.11pre-git
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574638
