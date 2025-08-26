From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_86Box:_doesn=E2=80=99t_launch_(missing_libgcrypt)?=
Date: Tue, 26 Aug 2025 21:44:28 +0000
Message-ID: <437267.c3225825209@nixpkgs.nixlore.dev>
In-Reply-To: <437267@nixpkgs.nixlore.dev>
References: <437267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437267#issuecomment-3225825209
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0n-s Thanks for the report, could you please provide more details? A config, perhaps?

I'm on GNOME / Wayland, and it runs on `master` (at this point in time).
```nix run github:nixos/nixpkgs/f7c8ea135741869895af97fbb7535be2589e6715#_86Box```
I have also tried checking out`nixpkgs` at that commit, and running this from the repo.
```bash
NIXPKGS_ALLOW_UNFREE=1 nix-shell --pure -I nixpkgs=. -p _86Box-with-roms \    
  --keep XDG_RUNTIME_DIR \
  --keep WAYLAND_DISPLAY\
  --keep DISPLAY \
  --keep DBUS_SESSION_BUS_ADDRESS \
  --run 'QT_QPA_PLATFORM=wayland 86Box'
```
Despite the pure-ish environment, the app starts fine.

https://github.com/user-attachments/assets/2da2eeaf-9a48-4ed9-a7c4-25c82f9d4476
