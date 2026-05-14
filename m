From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/boot: support additional initrd files
Date: Thu, 14 May 2026 10:34:09 +0000
Message-ID: <520069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520069
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most bootloaders support more than one initrd file to be set in the bootloader entries.

See https://uapi-group.org/specifications/specs/boot_loader_specification/:

> initrd specifies the initrd to use when executing the kernel (cpio image). The value is a path relative to the root > of the file system containing the boot entry snippet itself. This key may appear more than once, in which case > all specified images are used, in the order they are listed.

> Example:

> initrd /6a9857a393724b7a981ebb5b8495b9ea/3.8.0-2.fc19.x86_64/initrd
> initrd /6a9857a393724b7a981ebb5b8495b9ea/3.8.0-2.fc19.x86_64/modules

[GRUB](https://www.gnu.org/software/grub/manual/grub/html_node/initrd.html) also supports multiple of them.

The Asahi Linux installer puts (device-specific) firmware in a `vendorfw/firmware.cpio` archive on the ESP. It is not known during Nix evaluation.

If we would be able to configure it as an additional initrd line in the bootloader config, pointing to a relative path, the firmware would nicely show up as additional files in the initrd.

The current code we have is only tailored towards appending to the initrd during activation (initrd secrets) or appending to the initrd during build time (CPU microcode etc.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520069
