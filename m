From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 03:31:03 +0000
Message-ID: <488199.rc2796602288@nixpkgs.nixlore.dev>
In-Reply-To: <488199@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#discussion_r2796602288
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-required-mounts/eval-nvidia-gpu-preset.nix b/nixos/tests/nix-required-mounts/eval-nvidia-gpu-preset.nix

Ah... `nixos/tests` is for "NixOS [Integration] Tests", by which we mean we spawn VMs with the actual NixOS systems and actual instances of services, &c. Your test defines a NixOS system but it's never built or booted, you just use it, as per name, to "test evaluation". You can add this to `passthru.tests` if you like. Probably not too much waste if you reference `system.build.toplevel` even. Can use `extendModules` between the two variants, for brevity.
