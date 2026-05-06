From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: build xkb-console-keymap on build platform
Date: Wed, 06 May 2026 13:36:32 +0000
Message-ID: <517253.c4388605658@nixpkgs.nixlore.dev>
In-Reply-To: <517253@nixpkgs.nixlore.dev>
References: <517253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517253#issuecomment-4388605658
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as not-needed by the same self-correction as #517254 — `pkgs.runCommand` already emits `system = stdenv.buildPlatform.system` in `nixpkgs.crossSystem` builds via stdenv splicing.

Repro on `upstream/master @ 169fe20ef5f2`:

```
nix eval --impure --expr '
  let
    pkgs = import ./. { localSystem = "x86_64-linux"; crossSystem = "aarch64-linux"; };
    cross = (pkgs.nixos {
      fileSystems."/".device = "/dev/null";
      boot.loader.grub.enable = false;
      console.useXkbConfig = true;
      services.xserver.xkb.layout = "us";
      system.stateVersion = "26.05";
    }).config.console.keyMap;
  in { drv = cross.drvPath; system = cross.system; }
'
=> { drv = "/nix/store/1sskl1zr4xilxjrbkfkxqzg64jzhrdiz-xkb-console-keymap.drv";
     system = "x86_64-linux"; }
```

My "verified locally" before/after on the cross side was flawed — I never actually checked the upstream baseline, just assumed it was `aarch64-linux` based on a symptom from a project-local non-`crossSystem` setup. Apologies for the noise.
