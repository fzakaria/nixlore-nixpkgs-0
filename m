From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Fri, 04 Dec 2026 23:14:37 +0000
Message-ID: <597629.c7426864279@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7426864279
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chat suggested to try booting the system with kexec from anothes system. It did not work. I have seen plymouth for a second, then the screen did not get a signal and turned off. I did not see errors.

GRUB Config:

```
menuentry "NixOS - Configuration 807 (2026-12-04 - 26.11.937.dd3cfcafd316)" --class nixos {
search --set=drive1 --fs-uuid bac9eaf3-7480-4bc7-9155-6f030d661461
search --set=drive2 --fs-uuid bac9eaf3-7480-4bc7-9155-6f030d661461
  linux ($drive2)/nix/store/150572f9hbcd2c30wnqlhs8cmbqjz0af-linux-6.18.66/bzImage init=/nix/store/k1q663wfh16h8x2aan13p7nzwqz5q23i-nixos-system-gaming-26.11.937.dd3cfcafd316/init quiet rd.udev.log_level=3 rd.systemd.show_status=auto root=fstab splash loglevel=3 lsm=landlock,yama,bpf
  initrd ($drive2)/nix/store/3c5x09khq9llz1bnqs4dfxzl7m4b83v3-initrd-linux-6.18.66/initrd
}

menuentry "NixOS - Configuration 806 (2026-12-04 - 26.05.13936.ac588ef1c914)" --class nixos {
search --set=drive1 --fs-uuid bac9eaf3-7480-4bc7-9155-6f030d661461
search --set=drive2 --fs-uuid bac9eaf3-7480-4bc7-9155-6f030d661461
  linux ($drive2)/nix/store/377ynjjpfpa2fj5if8il9rij7xdvyxqx-linux-6.18.62/bzImage init=/nix/store/0bx1a9xb20hk4k4cmgxnc74zhkyxvmx2-nixos-system-gaming-26.05.13936.ac588ef1c914/init quiet rd.udev.log_level=3 rd.systemd.show_status=auto root=fstab splash loglevel=3 lsm=landlock,yama,bpf
  initrd ($drive2)/nix/store/65jp6s9qs13i8lpbqdy095mcxg9fg9i8-initrd-linux-6.18.62/initrd
}
```

Tried kexec commands:

```
kexec -l /mnt/nix/store/150572f9hbcd2c30wnqlhs8cmbqjz0af-linux-6.18.66/bzImage \
  --initrd=/mnt/nix/store/3c5x09khq9llz1bnqs4dfxzl7m4b83v3-initrd-linux-6.18.66/initrd \
  --command-line="init=/mnt/nix/store/k1q663wfh16h8x2aan13p7nzwqz5q23i-nixos-system-gaming-26.11.937.dd3cfcafd316/init boot.shell_on_fail loglevel=7 root=fstab lsm=landlock,yama,bpf"
systemctl kexec
```

```
kexec -l /mnt/nix/store/377ynjjpfpa2fj5if8il9rij7xdvyxqx-linux-6.18.62/bzImage \
  --initrd=/mnt/nix/store/65jp6s9qs13i8lpbqdy095mcxg9fg9i8-initrd-linux-6.18.62/initrd \
  --command-line="init=/mnt/nix/store/0bx1a9xb20hk4k4cmgxnc74zhkyxvmx2-nixos-system-gaming-26.05.13936.ac588ef1c914/init boot.shell_on_fail loglevel=7 root=fstab lsm=landlock,yama,bpf"
systemctl kexec
```
