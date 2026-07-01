From: "hunner" <hunner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Wed, 01 Jul 2026 18:52:16 +0000
Message-ID: <537215.c4859088961@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-4859088961
X-GitHub-Login: hunner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice thanks!

When trying this locally in wayland/hyprland I got this message: `Your sign-in won't be saved on this device. Install and unlock a system keyring (such as GNOME Keyring), then restart the app.`

I was running gnome-keyring, but `libsecret` isn't in the claude-desktop derivation so Chromium's `gnome-libsecret` couldn't access it. I added `libsecret` to the `buildInputs` and in `LD_LIBRARY_PATH` via `--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}` in `postFixup`.

Next, electron auto-selects the gnome-libsecret backend only when it [detects gnome](https://chromium.googlesource.com/chromium/src.git/+/master/docs/linux/password_storage.md) (or KDE). Since I use hyprland it falls back to the plaintext store and still says the signing won't be saved so I had to pass `--password-store=gnome-libsecret` via `--add-flags "--password-store=gnome-libsecret"` in `postFixup`. This is going to override it for everyone (kde users included) so probably not a one-size-fits-all fix.

So that is libsecret.

For cowork, it says `Cowork runs in a secure local virtual machine. Cowork requires QEMU. Install it with 'sudo apt install qemu-system-x86 ovmf virtiofsd', then restart Claude.`

I haven't finished getting cowork working, but it appears to need `qemu-system-x86_64` on `$PATH`, has a hardcoded firmware lookup for `/usr/share/OVMF/OVMF_{CODE,VARS}.fd` (yuck), and hardcoded `/usr/{libexec,bin}/virtiofsd` (yuck). These are from the claude-desktop's `app.asar`.
