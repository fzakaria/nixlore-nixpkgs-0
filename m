From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Appears as "electron" After Launch
Date: Mon, 14 Sep 2026 12:01:29 +0000
Message-ID: <505078.c5663561458@nixpkgs.nixlore.dev>
In-Reply-To: <505078@nixpkgs.nixlore.dev>
References: <505078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505078#issuecomment-5663561458
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since that problem still exists for me, I made a dirty workaround that I'd like to share this workaround made with homemanager.
This makes KDE pick the obsidian icon for programs running electron. 
This MIGHT apply the obsidian icon to other programs running by electron.

```
  home.file.obsidianIconWorkaround = {
    enable = true;
    target = ".local/share/applications/electron.desktop";
    text = ''
      [Desktop Entry]
      Comment=Workaround to show Obsidian icon in taskbar instead of Wayland icon
      Exec=electron
      Icon=obsidian
    '';
  };
```
