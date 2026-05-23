From: "ckiyme" <ckiyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Sat, 23 May 2026 14:23:45 +0000
Message-ID: <501286.c4525649217@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4525649217
X-GitHub-Login: ckiyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible this PR introduce a regression?
When trying to rebuild my system without config changes, I got this error during the starting up stage, after all packages were updated:

```bash
Failed to start user unit xdg-desktop-portal-gnome.service
warning: the following user units failed: xdg-desktop-portal-gnome.service
```

And when running `systemctl --user status xdg-desktop-portal-gnome.service` I see:

```shell
May 23 15:04:26 nixos systemd[2330]: Starting Portal service (GNOME implementation)...
May 23 15:04:26 nixos xdg-desktop-portal-gnome[88973]: Settings schema 'org.gnome.desktop.a11y.interface' does not contain a key named 'reduced-motion'
May 23 15:04:26 nixos systemd-coredump[88986]: [🡕] Process 88973 (.xdg-desktop-po) of user 1000 dumped core.
```

Hence, `xdg-desktop-portal-gnome` is looking for a non-existent `reduced-motion` key?
