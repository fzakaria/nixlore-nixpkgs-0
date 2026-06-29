From: "brainwave0" <brainwave0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install Steam and GDM without compiling pandas
Date: Mon, 29 Jun 2026 20:26:25 +0000
Message-ID: <536791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536791
X-GitHub-Login: brainwave0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to reinstall NixOS on my laptop, but it keeps trying to compile pandas for some reason, which always fails with an OOM error. I've narrowed down the offending options in my configuration.nix and have created this minimal config to reproduce the problem:

```
{ config, pkgs, ... }:
{
    imports = [ ./hardware-configuration.nix ];
    boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
    };
    services.displayManager.gdm.enable = true;
    programs.steam.enable = true;
    nixpkgs.config.allowUnfree = true;
}
```
Running nixos-install results in this output before I hit Ctrl-C:

```
copying channel...
building the configuration in /mnt/etc/nixos/configuration.nix...
evaluation warning: system.stateVersion is not set, defaulting to 26.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
these 28 derivations will be built:
  /nix/store/rcl2d5240vv2n975vfflxxal9gwqh8da-steam-1.0.0.85-fhsenv-rootfs.drv
  /nix/store/wyzqdsqq6z4f4qblzjgfwnmzjz2p4zj0-steam-1.0.0.85-bwrap.drv
  /nix/store/4x65q1l3lka00w9r1wr1b2agdbdn7kyy-steam-1.0.0.85.drv
  /nix/store/vrj2j1h5kz9n9brbkv7sqf27j4xg29pv-steam-run-1.0.0.85-fhsenv-rootfs.drv
  /nix/store/f0xmmmvi91hwrzqfyic25brc039dx28g-steam-run-1.0.0.85-bwrap.drv
  /nix/store/abxv5ak5qxrnh5q2wkjljxsfn4dnm75n-steam-run-1.0.0.85.drv
  /nix/store/43hscsff27p1rgqi87kdxlnk5hc5qa9w-system-path.drv
  /nix/store/s6n9pqaakhf1mxwkmx0zjpqc38paf5aa-python3.13-pybind11-3.0.4.drv
  /nix/store/5fbkimpya01znycrjmikf91nqv43318j-libcamera-0.7.0.drv
  /nix/store/5yilkc5sppank6fg4pzdj0jclllhcjly-python3.13-pandas-2.3.3.drv
  /nix/store/yvkpxlp5mfy3nwpiqznll226m9ia0021-python3.13-pyfakefs-6.0.0.drv
  /nix/store/bwi2cdcg97svpr2pjw8yvhm2bw3sl990-python3.13-distutils-80.10.1.drv
  /nix/store/jc09c408rv1vmvqsr3998jnf21wj5w6w-python3-3.13.13-env.drv
  /nix/store/skqngfxxf46gk6xjvrjzd5bmldn8c6mi-scons-4.10.1.drv
  /nix/store/5mniijbr5sr47wn7lk5pdwcy0cq2dspg-ffado-2.4.9.drv
  /nix/store/qhyg1r0n9q44qq8l1lkaj6alh6099p8y-roc-toolkit-0.4.0.drv
  /nix/store/m4520xvpwy2dna6v5kssyamldvql861j-pipewire-1.6.5.drv
  /nix/store/a1w4ddngc1hyq9lr5dlx9sqvyahr16x7-etc-alsa-conf.d-49-pipewire-modules.conf.drv
  /nix/store/m4cdfw8z5irqkqv04ijldg18psxdgzg4-dbus-1.drv
  /nix/store/6i8f76jw1zvm72xr90gq95x54ym2azrf-X-Restart-Triggers-dbus-broker.drv
  /nix/store/k1x9hp0sy6wv38ad4qszv3jadjk0mqsy-unit-dbus-broker.service.drv
  /nix/store/gz2ziq3zf3j88as34w314x0a6jfyn74y-user-units.drv
  /nix/store/9kalxwszh94griqr9k8gn3k8zyqbn1pc-unit-dbus-broker.service.drv
  /nix/store/9lifn1fhsbwrf9bilmzd6h34iyj8lv24-unit-accounts-daemon.service.drv
  /nix/store/p5sgqpdg676jfq61fsihqgqg3fspsy1p-system-units.drv
  /nix/store/6flcmqsv1qrb0rlabwsm45pj1pn3r5hi-etc.drv
  /nix/store/c7dfjxjv7m0zijhjn5jx9xcmh9nq7rql-activate.drv
  /nix/store/k9ppzmi5sqh0yp26sl2slg3ddc3vwp9p-nixos-system-nixos-26.05.20260623.667d5cf.drv
building '/nix/store/rcl2d5240vv2n975vfflxxal9gwqh8da-steam-1.0.0.85-fhsenv-rootfs.drv'...
building '/nix/store/vrj2j1h5kz9n9brbkv7sqf27j4xg29pv-steam-run-1.0.0.85-fhsenv-rootfs.drv'...
building '/nix/store/s6n9pqaakhf1mxwkmx0zjpqc38paf5aa-python3.13-pybind11-3.0.4.drv'...
building '/nix/store/5yilkc5sppank6fg4pzdj0jclllhcjly-python3.13-pandas-2.3.3.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
structuredAttrs is enabled
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/ck9jv8fpmsm0qrxp2azip9hb1lb9qrfh-source
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
source root is source
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tools/test-pybind11GuessPythonExtSuffix.cmake"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: unpackPhase
Running phase: configurePhase
unpacking source archive /nix/store/988a3gxymbapcvc93wmqf3njd8aj3ndx-source
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel -Cbuild-dir=build -Ccmake.args=-DBUILD_TESTING:BOOL=TRUE -Ccmake.args=-DPYBIND11_NOPYTHON:BOOL=FALSE
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tooling/debug/README"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel -Cbuild-dir=build
* Getting build dependencies for wheel...
* Getting build dependencies for wheel...
* Building wheel...
* Building wheel...
*** scikit-build-core 0.11.6 using CMake 4.1.2 (wheel)
*** Configuring CMake...
loading initial cache file build/CMakeInit.txt
-- The CXX compiler identification is GNU 15.2.0
-- Detecting CXX compiler ABI info
Warning: Schema ?org.gnome.system.locale? has path ?/system/locale/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy? has path ?/system/proxy/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.http? has path ?/system/proxy/http/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.https? has path ?/system/proxy/https/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.ftp? has path ?/system/proxy/ftp/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.socks? has path ?/system/proxy/socks/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
```

Disabling either Steam or GDM allows the installation to complete.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536791
