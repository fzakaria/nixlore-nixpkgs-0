From: "BennyDeeDev" <BennyDeeDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM ignores hyprland-uwsm session and defaults to standard hyprland
Date: Wed, 01 Apr 2026 12:35:02 +0000
Message-ID: <484328.c4169790794@nixpkgs.nixlore.dev>
In-Reply-To: <484328@nixpkgs.nixlore.dev>
References: <484328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484328#issuecomment-4169790794
X-GitHub-Login: BennyDeeDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people who need a fix now, this worked for me:

``` bash
systemd.services.display-manager.path = [ pkgs.uwsm ];
```

If you get a dbus error:
``` bash
environment.etc."xdg/autostart/ibus-daemon.desktop".text = "[Desktop Entry]\nOnlyShowIn=GNOME;\n";
```
