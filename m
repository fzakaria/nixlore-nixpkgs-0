From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add optional BrlAPI support
Date: Sun, 19 Jul 2026 08:52:23 +0000
Message-ID: <541371.c5015099916@nixpkgs.nixlore.dev>
In-Reply-To: <541371@nixpkgs.nixlore.dev>
References: <541371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541371#issuecomment-5015099916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit blocks the `nixpkgs-unstable` channel, e.g. test via
```
nix eval -f pkgs/top-level/release.nix unstable.drvPath
```

Apparently the mechanism is that we have `qemu.aarch64-darwin` in channel blockers (transitively) and this pulled `bluez` which is not supported on aarch64-darwin.  I expect we fix this via something like
```nix
brlttySupport ? !minimal && !stdenv.hostPlatform.isDarwin
```
