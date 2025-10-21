From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/login: Fix uaccess test.
Date: Tue, 21 Oct 2025 11:57:35 +0000
Message-ID: <453603.c3426233438@nixpkgs.nixlore.dev>
In-Reply-To: <453603@nixpkgs.nixlore.dev>
References: <453603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453603#issuecomment-3426233438
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, though there are more tests:
```
nixos/tests/budgie.nix:          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
nixos/tests/cinnamon-wayland.nix:          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
nixos/tests/cinnamon.nix:          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
nixos/tests/enlightenment.nix:          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
nixos/tests/gnome-extensions.nix:          assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
nixos/tests/gnome-flashback.nix:          assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
nixos/tests/gnome-xorg.nix:          assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
nixos/tests/gnome.nix:          assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
nixos/tests/login.nix:        # Change back to /dev/snd/timer after systemd-258.1
nixos/tests/lxqt.nix:          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
nixos/tests/mate.nix:          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
nixos/tests/pantheon.nix:          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
nixos/tests/xfce-wayland.nix:        machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
nixos/tests/xfce.nix:        machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
```

And some of these are `nixos-unstable` blockers.
