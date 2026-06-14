From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tests/prometheus-exporters: migrate to nspawn
Date: Sun, 14 Jun 2026 10:44:42 +0000
Message-ID: <531599.r4492785406@nixpkgs.nixlore.dev>
In-Reply-To: <531599@nixpkgs.nixlore.dev>
References: <531599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531599#pullrequestreview-4492785406
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we could speed up the tests even more by removing the hardcoded `<node>.shutdown()`, the processes get killed anyways.

And that way container tests aren't busy unmounting a ton of bindmounts on shutdown:
```
machine # [ 9459.522872] machine systemd[1]: nix-store-0j6jil4xc4ndp0kcqzjwbfywxvifl160\x2dlibmpc\x2d1.4.0.mount: Deactivated successfully.
machine # [ 9459.522941] machine systemd[1]: Unmounted /nix/store/0j6jil4xc4ndp0kcqzjwbfywxvifl160-libmpc-1.4.0.
machine # [ 9459.523165] machine systemd[1]: nix-store-0nrv9x54jzw1pyqz8kd53a6zckhc1zhn\x2dlibxau\x2d1.0.12.mount: Deactivated successfully.
machine # [ 9459.523235] machine systemd[1]: Unmounted /nix/store/0nrv9x54jzw1pyqz8kd53a6zckhc1zhn-libxau-1.0.12.
machine # [ 9459.523439] machine systemd[1]: nix-store-0p5cxk060lkz8lybz15m7xrjdh5wkfnf\x2dsound\x2dtheme\x2dfreedesktop\x2d0.8.mount: Deactivated successfully.
machine # [ 9459.523513] machine systemd[1]: Unmounted /nix/store/0p5cxk060lkz8lybz15m7xrjdh5wkfnf-sound-theme-freedesktop-0.8.
machine # [ 9459.523716] machine systemd[1]: nix-store-0r5hd8kslwxlx5vy876nalb14d55hx3r\x2dless\x2d692\x2dman.mount: Deactivated successfully.
machine # [ 9459.523783] machine systemd[1]: Unmounted /nix/store/0r5hd8kslwxlx5vy876nalb14d55hx3r-less-692-man.
machine # [ 9459.523985] machine systemd[1]: nix-store-0rz0p5xhgi8ca1jpsnxq2n9qq9fq280a\x2dnixos\x2dsystem\x2dmachine\x2dtest.mount: Deactivated successfully.
machine # [ 9459.524062] machine systemd[1]: Unmounted /nix/store/0rz0p5xhgi8ca1jpsnxq2n9qq9fq280a-nixos-system-machine-test.
machine # [ 9459.524269] machine systemd[1]: nix-store-0vbg5fm8lr168jw7irkw7cvszdjcijz5\x2diptables\x2d1.8.13.mount: Deactivated successfully.
```
I was a bit surprised by this first since the test-driver bind-mounts the whole store, but the Nix sandbox bind-mounts individual store-paths such that builds can't enumerate the whole store. I guess all the bindmounts inside the bind-mounted store are being unmounted as a result inside nspawn.
