From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Tue, 08 Dec 2026 04:46:15 +0000
Message-ID: <566223.r6234466291@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#pullrequestreview-6234466291
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I found one regression for people who build their own driver with `mkDriver`. A NixOS config that calls `mkDriver` without `modprobeSha256` now fails to evaluate. The udev rules call `lib.getExe cfg.package.modprobe`, and `modprobe` is `null`, so the error doesn't say what is missing. ex ::

```diff
             {
               assertion = !cfg.open || (nvidia_x11.open != null);
               message = ''
                 The selected NVIDIA package does not provide open kernel modules.
                 Set hardware.nvidia.open = false or choose a package branch with open module support.
               '';
             }
+            {
+              assertion = cfg.package.modprobe != null;
+              message = "The selected NVIDIA package does not provide nvidia-modprobe. Pass `modprobeSha256` to `mkDriver`; see pkgs/os-specific/linux/nvidia-x11/README.md.";
+            }
```

With this change, the same config fails with:

```
error:
Failed assertions:
- The selected NVIDIA package does not provide nvidia-modprobe. Pass `modprobeSha256` to `mkDriver`; see pkgs/os-specific/linux/nvidia-x11/README.md.
```

Could the release note also cover custom drivers? Two things change for them:

- `mkDriver` now needs `modprobeSha256`.
- `openSha256` changes, because `.github` and `CHANGELOG.md` are removed after the fetch. A hash prefetched from the GitHub archive, which was the usual way to get it, is still the old value. With that value, a fresh download fails with a hash mismatch.

## on mainline

```bash
# good
$ nix-instantiate --eval --strict --expr '(import ./nixos/lib/eval-config.nix { system = "x86_64-linux"; modules = [ ({ config, ... }: { nixpkgs.config.allowUnfree = true; boot.loader.grub.enable = false; fileSystems."/" = { device = "/dev/sda"; fsType = "ext4"; }; services.xserver.videoDrivers = [ "nvidia" ]; hardware.nvidia.open = true; hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver { version = "620.85.02"; sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ="; openSha256 = "sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo="; settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws="; persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as="; }; }) ]; }).config.services.udev.extraRules'
"KERNEL==\"tun\", TAG+=\"systemd\"\n[...] KERNEL==\"nvidia_uvm\", RUN+=\"/nix/store/gwf0r4lwa8f75yb7fmhkykjhxw0y5080-nvidia-modprobe-615.71.09/bin/nvidia-modprobe -u -c 0[...]"

$ git grep -n openSha256 -- pkgs/os-specific/linux/nvidia-x11/default.nix | head -1
pkgs/os-specific/linux/nvidia-x11/default.nix:45:    openSha256 = "sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo=";

$ nix-prefetch-url --unpack https://github.com/NVIDIA/open-gpu-kernel-modules/archive/620.85.02.tar.gz | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri
sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo=
```

## on this PR branch

```bash
# regression
$ nix-instantiate --eval --strict --expr '(import ./nixos/lib/eval-config.nix { system = "x86_64-linux"; modules = [ ({ config, ... }: { nixpkgs.config.allowUnfree = true; boot.loader.grub.enable = false; fileSystems."/" = { device = "/dev/sda"; fsType = "ext4"; }; services.xserver.videoDrivers = [ "nvidia" ]; hardware.nvidia.open = true; hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver { version = "620.85.02"; sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ="; openSha256 = "sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo="; settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws="; persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as="; }; }) ]; }).config.services.udev.extraRules'
[...]
       … while evaluating definitions from `nixos/modules/hardware/video/nvidia.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: lib.meta.getExe': The first argument is of type null, but it should be a derivation instead.

# the GitHub prefetch still gives the old value, so a custom openSha256 from it no longer matches
$ git grep -n openSha256 -- pkgs/os-specific/linux/nvidia-x11/default.nix | head -1
pkgs/os-specific/linux/nvidia-x11/default.nix:45:    openSha256 = "sha256-zSUiGs3gZfi86agNlIcOMeLKa3xCzpwfVaIunoqRIAw=";

$ nix-prefetch-url --unpack https://github.com/NVIDIA/open-gpu-kernel-modules/archive/620.85.02.tar.gz | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri
sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo=
```

## nixpkgs-review

`nixpkgs-review pr 566223 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'` at f81c97e on `x86_64-linux`: 49 built, 10 failed, 11 marked broken.

All 10 failures also fail on mainline:

- `haskellPackages.{cublas,cusparse,cufft,cusolver,libnvvm,nvvm,accelerate-llvm-ptx}` fail in Cabal's `Setup.hs` (`Variable not in scope: readHookedBuildInfo`).
- `nvidia_x11_beta_open` on kernel 7.3 (`latest`, `xanmod_latest`, `zen`) fails with `fatal error: linux/of_gpio.h: No such file or directory`.

```bash
$ nix-build -A haskellPackages.cublas --arg config '{ allowUnfree = true; cudaSupport = true; }' --no-out-link   # on mainline
[...]
       > Setup.hs:196:11: error: [GHC-88464]
       >     Variable not in scope:
       >       readHookedBuildInfo :: Verbosity -> FilePath -> IO HookedBuildInfo

$ nix-build -A linuxPackages_latest.nvidiaPackages.beta.open --arg config '{ allowUnfree = true; cudaSupport = true; }' --no-out-link   # on mainline
[...]
././common/inc/nv-linux.h:1730:10: fatal error: linux/of_gpio.h: No such file or directory
```

Otherwise, every other open and proprietary module built, from kernel 6.1 to 7.3, along with `nvidia_dc`, `legacy535`, `legacy580`, `vulkan_beta`, and the consumers of libXNVCtrl and nvidia-settings (mangohud, nvfancontrol, tuxclocker, gwe) builds.

```bash
$ nix-build --no-out-link --arg config '{ allowUnfree = true; cudaSupport = true; }' \
  -A linuxKernel.packages.linux_6_1.nvidia_x11_production_open \
  -A linuxKernel.packages.linux_6_6.nvidia_x11_production_open \
  -A linuxKernel.packages.linux_6_12.nvidia_x11_production_open \
  -A linuxPackages.nvidia_x11_production_open \
  -A linuxPackages_latest.nvidia_x11_production_open \
  -A linuxPackages_latest.nvidia_x11_vulkan_beta_open \
  -A linuxPackages.nvidia_x11_beta_open \
  -A linuxPackages_latest.nvidia_x11 \
  -A linuxPackages_latest.nvidia_dc \
  -A linuxPackages_latest.nvidia_x11_legacy535 \
  -A linuxPackages_latest.nvidia_x11_legacy580 \
  -A linuxPackages_latest.nvidia_x11_vulkan_beta \
  -A mangohud -A nvfancontrol -A tuxclocker -A gwe

[...]

/nix/store/8kqi0wxrlmbsqjv1irvvpryad766b68x-nvidia-open-620.85.02-6.1.194
/nix/store/x0xiaqw22bim11ya8xfmvmgpg057ygqm-nvidia-open-620.85.02-6.6.164
/nix/store/akv3knd7lxs5gfvvm5si0i4j81dkqsja-nvidia-open-620.85.02-6.12.121
/nix/store/8ywl052y1v4nqnbja6c796i5bl3gb46z-nvidia-open-620.85.02-6.18.67
/nix/store/2ajr9d8rzcp7sj8ff4kvpay28c9wk78c-nvidia-open-620.85.02-7.3.8
/nix/store/mxaj56c3853rviz1pk0p0ahjf4l2q7gb-nvidia-open-595.44.16-7.3.8
/nix/store/hnfggqq8qs8g0pfvwqkfdrdzp2jhhzpf-nvidia-open-595.45.04-6.18.67
/nix/store/0l7rd961r03rs67759wcbwb39ns4slb3-nvidia-x11-620.85.02
/nix/store/yig7bydbplwkf4f39df156i6kjrh9568-nvidia-dc-580.196.07
/nix/store/xqs4vhkb19in0pms0nrmvjm5zjrhyqwi-nvidia-x11-535.288.01
/nix/store/snn7dwi8k3kkmngx0ks3sjf1xwaiv385-nvidia-x11-580.196.07
/nix/store/n4mnw39rzvhbqm2gx4nd91r75ima60r6-nvidia-x11-595.44.16
/nix/store/qmcfgv32nm95d976rxfni6szy1kv64mp-mangohud-0.8.4
/nix/store/i2d1vqg12b5fsmh3rqq7f76xwdkmv1hs-nvfancontrol-0.5.1
/nix/store/zqhj3fxsjkk0arrkhm3d73hkksf2bg5d-tuxclocker-1.5.1-unstable-2026-08-19
/nix/store/yxxj3mvsgsq4mfs864k65vc7j73dycpw-gwe-0.15.9
```
