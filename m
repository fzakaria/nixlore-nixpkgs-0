From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Thu, 07 Aug 2025 18:49:35 +0000
Message-ID: <430883.c3165359141@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3165359141
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: `journalctl -b | grep -i file`

```
Aug 07 22:18:58 Ainz-NIX systemd[1]: Started Rule-based Manager for Device Events and Files.
Aug 07 22:18:58 Ainz-NIX systemd-fsck[990]: /dev/nvme1n1p1: 316 files, 122717/942794 clusters
Aug 07 22:18:58 Ainz-NIX systemd[1]: Found device WD Blue SN570 1TB EFI\x20File\x20System.
Aug 07 22:18:58 Ainz-NIX systemd[1]: Starting File System Check on /dev/disk/by-uuid/C227-45B9...
Aug 07 22:18:58 Ainz-NIX systemd[1]: Finished File System Check on /dev/disk/by-uuid/C227-45B9.
Aug 07 22:18:58 Ainz-NIX systemd-vconsole-setup[1025]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c
 /etc/kbd/consolefonts/ter-124b.psf.gz: No such file or directory
Aug 07 22:18:58 Ainz-NIX systemd-vconsole-setup[1025]: setfont: ERROR setfont.c:435 kfont_load_font: Unable to find file: ter-124b
Aug 07 22:18:58 Ainz-NIX systemd-vconsole-setup[1102]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c /etc/kbd/keymaps/i386/qwerty/us.map.gz: No such file or directory
Aug 07 22:18:58 Ainz-NIX systemd-vconsole-setup[1102]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c /nix/store/mnsgwa8w8bxx8hicrsn8chj3q8vy39gz-kbd-2.7.1/share/keymaps/i386/qwerty/us.map.gz: No such file or directory
Aug 07 22:18:58 Ainz-NIX systemd-vconsole-setup[1102]: loadkeys: Unable to open file: us: No such file or directory
Aug 07 22:18:59 Ainz-NIX systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
Aug 07 22:18:59 Ainz-NIX systemd[1]: Reached target Local File Systems.
Aug 07 22:18:59 Ainz-NIX systemd[1]: Starting Create System Files and Directories...
Aug 07 22:18:59 Ainz-NIX systemd-tmpfiles[1144]: Opening file "/tmp/.X11-unix/X0" failed, proceeding without lock: No such device or address
Aug 07 22:18:59 Ainz-NIX systemd[1]: Finished Create System Files and Directories.
Aug 07 22:18:59 Ainz-NIX systemd[1]: Mounting Arbitrary Executable File Formats File System...
Aug 07 22:18:59 Ainz-NIX systemd[1]: Mounted Arbitrary Executable File Formats File System.
```

All I can deduce from this log is `/nix` is not mounted in time for vconsole-setup. If we just delay the service a bit until after `local-fs.target`, it works as expected.

Might be interesting:

```
Aug 07 22:18:59 Ainz-NIX systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
```

and

```
Aug 07 22:18:59 Ainz-NIX systemd-tmpfiles[1144]: Opening file "/tmp/.X11-unix/X0" failed, proceeding without lock: No such device or address
```
