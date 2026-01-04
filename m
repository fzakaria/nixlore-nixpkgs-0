From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dsda-launcher: Wad selector fails to open with rg.gtk.Settings.FileChooser' is not installed
Date: Sun, 04 Jan 2026 18:41:19 +0000
Message-ID: <476717.c3708323563@nixpkgs.nixlore.dev>
In-Reply-To: <476717@nixpkgs.nixlore.dev>
References: <476717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476717#issuecomment-3708323563
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed Gnome and was able to repro.
If I uninstall `qtct`, a non-gnome native file picker will successfully open.

To use the `xdg-desktop-portal-gnome` file picker, I had to set the following:
```nix
qt = {
  enable = true;
  platformTheme = "gnome";
  style = "adwaita-dark";
};
```
