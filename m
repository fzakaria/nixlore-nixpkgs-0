From: "pjjonas" <pjjonas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Fri, 14 Nov 2025 22:29:14 +0000
Message-ID: <461676.c3534914486@nixpkgs.nixlore.dev>
In-Reply-To: <461676@nixpkgs.nixlore.dev>
References: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676#issuecomment-3534914486
X-GitHub-Login: pjjonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case the file /boot/loader/random-seed exists but I have a similar error message:
```
sudo nixos-rebuild switch --flake .
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
Assertion 'n <= st.st_size + 1' failed at src/basic/efivars.c:104, function efi_get_variable(). Aborting.
Traceback (most recent call last):
  File "/nix/store/91rn4hxsjr7v43gzq70irhvfkkkwsbc7-systemd-boot/bin/systemd-boot", line 452, in <module>
    main()
    ~~~~^^
  File "/nix/store/91rn4hxsjr7v43gzq70irhvfkkkwsbc7-systemd-boot/bin/systemd-boot", line 435, in main
    install_bootloader(args)
    ~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/91rn4hxsjr7v43gzq70irhvfkkkwsbc7-systemd-boot/bin/systemd-boot", line 339, in install_bootloader
    installed_out = run(
                    ~~~^
        [f"{SYSTEMD}/bin/bootctl", f"--esp-path={EFI_SYS_MOUNT_POINT}", "status"],
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        stdout=subprocess.PIPE,
        ^^^^^^^^^^^^^^^^^^^^^^^
    ).stdout
    ^
  File "/nix/store/91rn4hxsjr7v43gzq70irhvfkkkwsbc7-systemd-boot/bin/systemd-boot", line 58, in run
    return subprocess.run(cmd, check=True, text=True, stdout=stdout)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/2gcl8s7879s6pa9jyvvf2n3ak0f3wpfk-systemd-258.1/bin/bootctl', '--esp-path=/boot', 'status']' died with <Signals.SIGABRT: 6>.
Failed to install bootloader
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/84dbv06gv2lvcq6rr3a322pzrw55ak65-nixos-system-v110-25.11.20251112.c5ae371/bin/switch-to-configuration switch' returned non-zero exit status 1.


```
