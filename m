From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Sun, 08 Feb 2026 16:57:10 +0000
Message-ID: <488199.c3867552855@nixpkgs.nixlore.dev>
In-Reply-To: <488199@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#issuecomment-3867552855
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvidia-gpu preset unconditionally accesses `hardware.graphics.package`, `hardware.graphics.extraPackages`, and what would now be `hardware.graphics.driverSearchPath`, all of which only receive values when `hardware.graphics.enable = true`. Without it, enabling the preset after the first commit in this PR would produce:

```
error: The option `hardware.graphics.driverSearchPath' was accessed but has no value defined. Try setting the option.
```

On `master`, this configuration instead triggers the same infinite recursion described above, since the read goes through `systemd.tmpfiles.settings`.

The second commit adds `hardware.graphics.enable = lib.mkDefault true` to the nvidia-gpu preset's config block, making the implicit dependency explicit. Of course the `mkDefault` (priority 1000) remains overridable by any explicit user setting (priority 100).

This follows the convention used by other modules that depend on driver paths:

https://github.com/NixOS/nixpkgs/blob/5a2cd6300007e1a4b80fd17b6a489725d36e26d2/nixos/modules/services/misc/graphical-desktop.nix#L44

https://github.com/NixOS/nixpkgs/blob/5a2cd6300007e1a4b80fd17b6a489725d36e26d2/nixos/modules/services/wayland/cage.nix#L116
