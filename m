From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Fri, 19 Dec 2025 20:38:13 +0000
Message-ID: <469340.c3676528977@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3676528977
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pipe that is left behind (probably due to https://github.com/OpenTabletDriver/OpenTabletDriver/issues/3804) is owned by gdm-greeter:

On GNOME 49 an `OpenTabletDriver` process is getting created by `gdm-greeter`, before you log into the session. Seems like since it's a user service and is wanted by `graphical-session.target`, for some reason systemd decides that gdm should also run this, even though `gdm-greeter` has `isSystemUser = true`. And after you log in, a second `OpenTabletDriver` process gets created which produces the "Daemon is already running" error.
On GNOME 48 this process is only created only once for your user, as expected.

When https://github.com/NixOS/nixpkgs/issues/458058 is fixed, probably this will work too.
