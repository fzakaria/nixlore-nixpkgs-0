From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: unable to log in
Date: Tue, 02 Jun 2026 19:32:26 +0000
Message-ID: <490431.c4606333445@nixpkgs.nixlore.dev>
In-Reply-To: <490431@nixpkgs.nixlore.dev>
References: <490431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490431#issuecomment-4606333445
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro on 26.05 (b51242d7d43689db2f3be91bd05d5b24fbb469c4). I have
```nix
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # but also (unrelated?)
  programs.niri.enable = true;
  programs.ewm.enable = true; # <from https://codeberg.org/ezemtsov/ewm>
```
```
$ journalctl -b-1 -u display-manager
[snip]
jun 02 21:11:00 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:11:00 perscitia gdm[2002]: Gdm: Child process -2133 was already dead.
jun 02 21:11:00 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:11:00 perscitia gdm[2002]: Gdm: Child process -2152 was already dead.
jun 02 21:11:00 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:11:00 perscitia gdm[2002]: Gdm: Child process -2152 was already dead.
jun 02 21:11:00 perscitia gdm[2002]: Gdm: GdmDisplay: Session never registered, failing
jun 02 21:11:00 perscitia gdm[2002]: Gdm: GdmLocalDisplayFactory: maximum number of display failures reached. Giving up.
jun 02 21:11:00 perscitia gdm[2002]: Gdm: Child process -2169 was already dead.
```
I'll see if `services.displayManager.gdm.debug = true;` gives me something more.
