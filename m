From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: System.map in kernel.dev makes external modules run depmod, breaking aggregateModules (v4l2loopback)
Date: Wed, 21 Oct 2026 09:38:00 +0000
Message-ID: <576406.c6312830197@nixpkgs.nixlore.dev>
In-Reply-To: <576406@nixpkgs.nixlore.dev>
References: <576406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576406#issuecomment-6312830197
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same issue with `linuxPackages_latest.yt6801` on nixos-unstable (02c087f) with Linux 7.3. `nixos-hardware`'s TUXEDO InfinityBook modules add it to `boot.extraModulePackages`[^1]:

```
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/...-yt6801-1.0.30-20250430/lib/modules/7.3.0/modules.softdep' and
  `/nix/store/...-linux-7.3-modules/lib/modules/7.3.0/modules.softdep'
```

[^1]: Note that `tuxedo-drivers` actually fails earlier, see #576266; I only got this far with a local override, and that override's output contains the same `modules.*` files, so it would collide as well.
