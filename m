From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch all references of `/var/run` to `/run` in NixOS module and linux-only pakcages
Date: Thu, 08 Oct 2026 20:21:51 +0000
Message-ID: <571860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571860
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In many distro, `/var/run` has been replaced by `/run` years ago:
https://askubuntu.com/questions/57297/why-has-var-run-been-migrated-to-run
https://unix.stackexchange.com/questions/13972/what-is-this-new-run-filesystem
https://unix.stackexchange.com/questions/175345/difference-between-run-and-var-run

Then added in FHS 3.0 since 2015: https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch03s15.html
> The purposes of this directory were once served by `/var/run`. In general, programs may continue to use `/var/run` to fulfill the requirements set out for `/run` for the purposes of backwards compatibility. Programs which have migrated to use `/run` should cease their usage of `/var/run`, except as noted in the section on `/var/run`.

NixOS, like many other distro using systemd, has a default [`/etc/tmpfiles.d/var.conf`](https://github.com/systemd/systemd/blob/bde980af1e4ce17ced36ecea426c1d32f85d4fee/tmpfiles.d/var.conf.in#L12):
https://github.com/NixOS/nixpkgs/blob/1cfe0c2cec7ece6f8f46ecae086e81435971839a/nixos/modules/system/boot/systemd/tmpfiles.nix#L332
that read by [`systemd-tmpfiles`](https://www.freedesktop.org/software/systemd/man/latest/systemd-tmpfiles.html) in the unit `systemd-tmpfiles-setup.service` which will create the symlink to `/run`.

The current usage of [`/run` 88 files](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+-path%3A.patch+%2Fvar%2Frun&type=code) is far more than [`/var/run` 1.3k files](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+-path%3A.patch+-content%3A%2Frun%2Fcurrent-system+-content%3A%2Frun%2Fbooted-system+-content%3A%2Frun%2Fopengl-driver+-content%3A%2Frun%2Fwrappers+-path%3A%2Frun+%2Frun&type=code)

It's reasonable for some module not using `/var/run` like https://github.com/NixOS/nixpkgs/blob/1cfe0c2cec7ece6f8f46ecae086e81435971839a/nixos/modules/services/networking/rpcbind.nix#L41-L48

`/run` doesn't exists on BSDs and macOS: https://github.com/redis/redis/issues/8001, so we could skip packages that supports `*-darwin`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571860
