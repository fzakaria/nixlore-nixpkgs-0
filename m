From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install: should check whether root directory is owned by root
Date: Sat, 09 Aug 2025 13:23:58 +0000
Message-ID: <432261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432261
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By some funny accident, I managed to make the root directory to be owned by my user instead of `root`. This causes systemd to complain with warnings, for example:
```
systemd-tmpfiles[1377]: Detected unsafe path transition / (owned by soveu) → /dev (owned by root) during canonicalization of dev.
```
However, the boot process goes on. In my case it ended with `/run/opengl-driver` not being mounted, so GNOME could not start graphical session.
```
Aug 09 12:18:57 gaming gnome-shell[2076]: MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-dri>
Aug 09 12:18:57 gaming .gnome-shell-wr[2076]: Failed to open gpu '/dev/dri/card0': Failed to initialize render device for /dev/dri/card0: Failed to create gbm device: No such file or directory, Missing>
Aug 09 12:18:57 gaming .gnome-shell-wr[2076]: Thread 'KMS thread' will be using high priority scheduling
Aug 09 12:18:57 gaming gnome-shell[2076]: Failed to setup: No GPUs found
Aug 09 12:18:57 gaming systemd[2003]: org.gnome.Shell@wayland.service: Failed with result 'protocol'.
Aug 09 12:18:57 gaming systemd[2003]: Failed to start GNOME Shell on Wayland.
```
I had to switch tty by `ctrl+alt+f2` and then do `chown root:root /` to fix this, however, I'm not really sure how I ended up with this, I have been just following the guide for manual installation: https://nixos.org/manual/nixos/stable/#sec-installation-manual-installing

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432261
