From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 14:47:40 +0000
Message-ID: <489208.rc2793707769@nixpkgs.nixlore.dev>
In-Reply-To: <489208.rc2792732935@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.rc2792732935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2793707769
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
> @@ -321,6 +321,14 @@ def build_and_activate_system(
> [...]
>  
> +    if args.diff and args.action in (
> +        Action.SWITCH.value,
> +        Action.BOOT.value,
> +        Action.BUILD.value,
> +        Action.TEST.value
> +    ):
> +        nix.diff_closures(path_to_config)

I suppose it might be useful in other actions, but it's a bit unintuitive. For instance, with `build-vm` I get this output:
```
SDL2_image: ∅ → 2.8.8, +284.9 KiB
X-Restart-Triggers-wpa_supplicant: ε → ∅
capstone: ∅ → 5.0.6, +30022.5 KiB
closure: ∅ → ε, +1398.8 KiB
dtc: ∅ → 1.7.2, +547.3 KiB
etc-systemd-timesyncd.conf: ε → ∅
etc-wpa_supplicant-nixos.conf: ε → ∅
gfxstream: ∅ → 0.1.2, +8135.5 KiB
libcacard: ∅ → 2.8.1, +137.7 KiB
libiscsi: ∅ → 1.20.0, +512.9 KiB
libslirp: ∅ → 4.9.1, +180.3 KiB
mtools: 4.0.49 → ∅, -448.4 KiB
qemu-host-cpu-only: ∅ → 10.2.0, +405210.6 KiB
run-nixos: ∅ → ε
rutabaga_gfx: ∅ → 0.1.6, +9736.5 KiB
spice: ∅ → 0.16.0, +1489.9 KiB
unit-qemu-guest-agent.service: ∅ → ε
unit-script-wpa_supplicant: ε → ∅
unit-systemd-timesyncd.service: ε → ∅
unit-wpa_supplicant.service: ε → ∅
usbredir: ∅ → 0.15.0, +137.4 KiB
vde2: ∅ → 2.3.3, +715.8 KiB
virglrenderer: ∅ → 1.2.0, +3946.0 KiB
vte: ∅ → 0.82.3, +2563.2 KiB
wolfssl-all: ∅ → 5.8.4, +4921.6 KiB
wpa_supplicant: 2.11 → ∅, -4086.5 KiB
Done. The virtual machine can be started by running /nix/store/fx814p35bp2adcj7l6yk9v6nvczbipms-nixos-vm/bin/run-nixos-vm
```
The user might assume it's the diff between the last vm they built, but it's of course still comparing to their current system.

If you think this is good, we should change the warning I added in `parse_args` (`src/nixos_rebuild/__init__.py:274`) since it will no longer be just a no-op.
