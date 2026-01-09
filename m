From: "bwolf" <bwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk: 100% cpu usage and no print-dialog shown
Date: Fri, 09 Jan 2026 22:37:59 +0000
Message-ID: <477826.c3730815229@nixpkgs.nixlore.dev>
In-Reply-To: <477826@nixpkgs.nixlore.dev>
References: <477826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477826#issuecomment-3730815229
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue too, running NixOS 25.11 (`nixpkgs: github:NixOS/nixpkgs/64049ca74d63e971b627b5f3178d95642e61cedd?narHash=sha256-yA/CuWyqm%2BAQo2ivGy6PlYrjZBQm7jfbe461%2B4HF2fo%3D (2026-01-02 03:49:13)`) I also use Niri as compositor, have full Gnome installed and use GDM as a greeter. Initially I thought that something with Niri has changed, but  when I login into GNOME, printing also doesn't work. I noticed that the GNOME print dialog (from the desktop portal) does not show my printer (only Print to File) and it freezes. Moreover printing from Firefox also does not work. Clicking print in the Firefox print preview freezes Firefox completely.

Some more info:
```sh
journalctl --user-unit xdg-desktop-portal-gnome.service -n 10
Jan 09 23:32:54 ito systemd[5636]: xdg-desktop-portal-gnome.service: Failed with result 'signal'.
Jan 09 23:32:54 ito systemd[5636]: xdg-desktop-portal-gnome.service: Consumed 27.021s CPU time, 35.8M memory peak.
Jan 09 23:32:54 ito systemd[5636]: Starting Portal service (GNOME implementation)...
Jan 09 23:32:54 ito systemd[5636]: Started Portal service (GNOME implementation).
Jan 09 23:33:00 ito systemd[5636]: Stopping Portal service (GNOME implementation)...
Jan 09 23:33:00 ito systemd[5636]: Stopped Portal service (GNOME implementation).
Jan 09 23:33:05 ito systemd[5636]: Dependency failed for Portal service (GNOME implementation).
Jan 09 23:33:05 ito systemd[5636]: xdg-desktop-portal-gnome.service: Job xdg-desktop-portal-gnome.service/start failed with result 'dependency'.
Jan 09 23:33:12 ito systemd[8401]: Starting Portal service (GNOME implementation)...
Jan 09 23:33:12 ito systemd[8401]: Started Portal service (GNOME implementation).
```
