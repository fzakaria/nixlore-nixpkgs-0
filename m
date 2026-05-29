From: "SMC17" <SMC17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ydotool: autoload uinput kernel module
Date: Fri, 29 May 2026 00:54:25 +0000
Message-ID: <522053.c4569522377@nixpkgs.nixlore.dev>
In-Reply-To: <522053@nixpkgs.nixlore.dev>
References: <522053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522053#issuecomment-4569522377
X-GitHub-Login: SMC17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# nixpkgs#522053 reply draft — bokicoder uinput suggestion

Thanks, applied. `hardware.uinput.enable = true` is the right call here. It brings in the `uinput` group and the `static_node=uinput` udev rule on top of the `boot.kernelModules` line, which is what the other consumers (`keyd`, `kanata`, `kmonad`, `xppen`, `weylus`, `evremap`, `sunshine`, `crossmacro`) already do via the same module. Dropped the now-redundant `ProtectKernelModules` explainer comment since the canonical-idiom call site does not need it.

Pushed in `6a6bd42`. Local `nix-instantiate --eval` against a synthetic `programs.ydotool.enable = true` config confirms the change is a strict superset (adds the `uinput` group + the `static_node=uinput` udev rule; preserves the `boot.kernelModules` entry and the existing `ydotool` group). ofborg will re-run on the new revision.
