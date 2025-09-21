From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: atomically update copied destination files
Date: Sun, 21 Sep 2025 13:22:56 +0000
Message-ID: <444960.c3315993611@nixpkgs.nixlore.dev>
In-Reply-To: <444960@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960#issuecomment-3315993611
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this locally and it seems to work correctly:
```
building '/nix/store/5r7ljf6wfvkhhd5nyl8kl01460ly5y4r-nixos-system-wolfgang-25.11.git.8eaee1103447M.drv'...
Traceback (most recent call last):
  File "/nix/store/84skyv6gf8lcsd5fajl5s1al4fp1rjd2-systemd-boot/bin/systemd-boot", line 454, in <module>
    main()
    ~~~~^^
  File "/nix/store/84skyv6gf8lcsd5fajl5s1al4fp1rjd2-systemd-boot/bin/systemd-boot", line 437, in main
    install_bootloader(args)
    ~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/84skyv6gf8lcsd5fajl5s1al4fp1rjd2-systemd-boot/bin/systemd-boot", line 402, in install_bootloader
    raise e
  File "/nix/store/84skyv6gf8lcsd5fajl5s1al4fp1rjd2-systemd-boot/bin/systemd-boot", line 391, in install_bootloader
    write_entry(*gen, machine_id, bootspec, current=is_default)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/84skyv6gf8lcsd5fajl5s1al4fp1rjd2-systemd-boot/bin/systemd-boot", line 188, in write_entry
    initrd = copy_from_file(bootspec.initrd)
  File "/nix/store/84skyv6gf8lcsd5fajl5s1al4fp1rjd2-systemd-boot/bin/systemd-boot", line 179, in copy_from_file
    copy_if_not_exists(store_file_path, BOOT_MOUNT_POINT / efi_file_path)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/84skyv6gf8lcsd5fajl5s1al4fp1rjd2-systemd-boot/bin/systemd-boot", line 68, in copy_if_not_exists
    shutil.copyfile(source, dest)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/shutil.py", line 273, in copyfile
    _fastcopy_sendfile(fsrc, fdst)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/shutil.py", line 164, in _fastcopy_sendfile
    raise err from None
  File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/shutil.py", line 150, in _fastcopy_sendfile
    sent = os.sendfile(outfd, infd, offset, blocksize)
OSError: [Errno 28] No space left on device: '/nix/store/m5ciffx87n7s2xchliavf10xbck7rk84-initrd-linux-6.12.47/initrd' -> '/boot/EFI/nixos/m5ciffx87n7s2xchliavf10xbck7rk84-initrd-linux-6.12.47-initrd.efi'
Failed to install bootloader
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/w7059ydzax57z58fsx371nc9pi2vbp6s-nixos-system-wolfgang-25.11.git.8eaee1103447M/bin/switch-to-configuration switch' returned non-zero exit status 1.
~/src/nix/vuizvui   ls /boot/EFI/nixos/m5ciffx87n7s2xchliavf10xbck7rk84-initrd-linux-6.12.47-initrd.efi
ls: cannot access '/boot/EFI/nixos/m5ciffx87n7s2xchliavf10xbck7rk84-initrd-linux-6.12.47-initrd.efi': No such file or directory
```
After this, I removed some generations and re-ran `nixos-rebuild switch`. The initrd was written and is the length as the one in the nix store.
