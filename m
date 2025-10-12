From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cemu
Date: Sun, 12 Oct 2025 05:56:22 +0000
Message-ID: <451243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451243
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Add cemu to your environment.systemPackages [];

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308808270

### Relevant log output
```console
[annoyingrains@Dragon:~/dotfiles]$ sudo nixos-rebuild switch
warning: Git tree '/home/annoyingrains/dotfiles' is dirty
building the system configuration...
warning: Git tree '/home/annoyingrains/dotfiles' is dirty
error: Cannot build '/nix/store/nykyfck2m3n8czgg4rzpw0s3szif1r0a-cemu-2.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6nfasaq3k23g4xr8yil5k09kmmbv89np-cemu-2.6
       Last 25 log lines:
       > Package 'sysprof-capture-4', required by 'glib-2.0', not found
       > Package sysprof-capture-4 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `sysprof-capture-4.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'sysprof-capture-4', required by 'glib-2.0', not found
       > Package sysprof-capture-4 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `sysprof-capture-4.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'sysprof-capture-4', required by 'glib-2.0', not found
       > -- Found GTK3: /nix/store/m9disdwacfbmfpl9x6v7h7011rbahz7f-gtk+3-3.24.49/lib/libgtk-3.so;/nix/store/m9disdwacfbmfpl9x6v7h7011rbahz7f-gtk+3-3.24.49/lib/libgdk-3.so;/nix/store/6qi8skh85ci2k9gvl27nnh3kiy32qnsz-zlib-1.3.1/lib/libz.so;/nix/store/ip307bx446760hyvzqpraq0p5rj137g6-pango-1.56.3/lib/libpangocairo-1.0.so;/nix/store/ip307bx446760hyvzqpraq0p5rj137g6-pango-1.56.3/lib/libpango-1.0.so;/nix/store/kcbx326fsyv0577dpwa9b1pqviklnl7z-harfbuzz-11.2.1/lib/libharfbuzz.so;/nix/store/vafr0szrkqr8ifz077pfq7ycqlv5g71l-at-spi2-core-2.56.2/lib/libatk-1.0.so;/nix/store/wqrff8yya0xizbyshd7wjp0l74gm8k60-cairo-1.18.4/lib/libcairo-gobject.so;/nix/store/wqrff8yya0xizbyshd7wjp0l74gm8k60-cairo-1.18.4/lib/libcairo.so;/nix/store/cv2zv1lfrfa3q5hyrdhi6qygbh0sczhg-gdk-pixbuf-2.42.12/lib/libgdk_pixbuf-2.0.so;/nix/store/zqzyq9l84rfh3nv7cckh4q8ikl180h39-glib-2.84.4/lib/libgio-2.0.so;/nix/store/zqzyq9l84rfh3nv7cckh4q8ikl180h39-glib-2.84.4/lib/libgobject-2.0.so;/nix/store/zqzyq9l84rfh3nv7cckh4q8ikl180h39-glib-2.84.4/lib/libglib-2.0.so (found version "3.24.49")
       > -- Could NOT find bluez (missing: bluez_DIR)
       > -- Checking for one of the modules 'bluez-1.0;bluez'
       > -- Found bluez: /nix/store/0lxvvkdm8j6ry2fx5hynwh9bszmcgg3s-bluez-5.83/lib/libbluetooth.so (found version "5.83")
       > -- Found OpenGL: /nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib/libOpenGL.so
       > CMake Error at dependencies/discord-rpc/CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/nykyfck2m3n8czgg4rzpw0s3szif1r0a-cemu-2.6.drv
error: Cannot build '/nix/store/qyzm1k29g3i4b3qs8lysmx6qh4c8hwka-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w1vw2065kmfak3v0dp0d7xhqsknhl37v-system-path
error: Cannot build '/nix/store/wwjr0rppb3b240b2xhah9a9ln3jrrjp9-nixos-system-Dragon-25.11.20251009.0b4defa.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jpmzz7nnjwylw7zr2pwp4nw5983i0kyg-nixos-system-Dragon-25.11.20251009.0b4defa
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/annoyingrains/dotfiles#nixosConfigurations."Dragon".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`

### Notify maintainers

@zhaofengli @baduhai

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451243
