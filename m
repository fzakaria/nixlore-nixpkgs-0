From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 04:08:34 +0000
Message-ID: <488199.rc2796672611@nixpkgs.nixlore.dev>
In-Reply-To: <488199.rc2796602288@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev> <488199.rc2796602288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#discussion_r2796672611
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-required-mounts/eval-nvidia-gpu-preset.nix b/nixos/tests/nix-required-mounts/eval-nvidia-gpu-preset.nix

Relocated to `passthru.tests` on the package. Base config omits explicit `hardware.graphics.enable` so it exercises the `mkDefault` path from the second commit; `extendModules` layers on explicit `hardware.graphics.enable = true` for the recursion-fix variant. Both assert `system.build.toplevel` evaluates.
