From: "witchwildterror" <witchwildterror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass --preserve-env to sudo calls
Date: Wed, 18 Feb 2026 23:16:12 +0000
Message-ID: <491848.c3923703052@nixpkgs.nixlore.dev>
In-Reply-To: <491848@nixpkgs.nixlore.dev>
References: <491848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491848#issuecomment-3923703052
X-GitHub-Login: witchwildterror
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, it works now. thank you.
```
nixos-rebuild-ng $ ./result/bin/nixos-rebuild -v --no-reexec --sudo --install-bootloader switch
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."sss".config.system.build.toplevel', '--no-link', '-v'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/aw6ikgrq68czx6r71n96mkxc5pvzwr37-nixos-system-sss-26.05.20260217.0182a36\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['test', '-f', PosixPath('/nix/store/aw6ikgrq68czx6r71n96mkxc5pvzwr37-nixos-system-sss-26.05.20260217.0182a36/nixos-version')], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['sudo', '--preserve-env', 'nix-env', '-p', PosixPath('/nix/var/nix/profiles/system'), '--set', PosixPath('/nix/store/aw6ikgrq68czx6r71n96mkxc5pvzwr37-nixos-system-sss-26.05.20260217.0182a36')], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['test', '-d', '/run/systemd/system'], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['sudo', '--preserve-env', 'systemd-run', '-E', 'LOCALE_ARCHIVE', '-E', 'NIXOS_INSTALL_BOOTLOADER', '-E', 'NIXOS_NO_CHECK', '--collect', '--no-ask-password', '--pipe', '--quiet', '--service-type=exec', '--unit=nixos-rebuild-switch-to-configuration', PosixPath('/nix/store/aw6ikgrq68czx6r71n96mkxc5pvzwr37-nixos-system-sss-26.05.20260217.0182a36/bin/switch-to-configuration'), 'switch'], kwargs={}, extra_env={'NIXOS_INSTALL_BOOTLOADER': '1'}
Checking switch inhibitors... done
Copied "/nix/store/5j9cg6adv3d2l403fcfklz4lmf9fd0l8-systemd-258.3/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/5j9cg6adv3d2l403fcfklz4lmf9fd0l8-systemd-258.3/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Random seed file /boot/loader/random-seed successfully refreshed (32 bytes).
Created EFI boot entry "Linux Boot Manager".
activating the configuration...
setting up /etc...
reloading user units for pk...
restarting sysinit-reactivation.target
Done. The new configuration is /nix/store/aw6ikgrq68czx6r71n96mkxc5pvzwr37-nixos-system-sss-26.05.20260217.0182a36
```
