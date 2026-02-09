From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 08:44:59 +0000
Message-ID: <485123.c3870199106@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870199106
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's not what that did, really. XDG_DATA_DIRS should be set normally with that change or without.

Previously `programs.hyprland.withUWSM` configured UWSM directly:

https://github.com/NixOS/nixpkgs/blob/874985cfccbb94ed17cc19d2ae1c8e9191b1f886/nixos/modules/programs/wayland/hyprland.nix#L99-L109

With https://github.com/NixOS/nixpkgs/commit/9128dd3103ce1305cd8e2d4dde2f249608447b4c, it switched to relying on `services.displayManager` to populate `XDG_DATA_DIRS`, removing the manual config:

https://github.com/NixOS/nixpkgs/blob/9128dd3103ce1305cd8e2d4dde2f249608447b4c/nixos/modules/programs/wayland/hyprland.nix#L93

https://github.com/NixOS/nixpkgs/blob/9128dd3103ce1305cd8e2d4dde2f249608447b4c/nixos/modules/programs/wayland/hyprland.nix#L102-L104

Now with https://github.com/NixOS/nixpkgs/commit/65a8d3d7b679ab1a091146c3dff072f2e92b678c `services.displayManager` isn't enabled by the UWSM module, meaning `XDG_DATA_DIRS` is not populated, since it's only set when `services.displayManager.enable` is true

https://github.com/NixOS/nixpkgs/blob/d6c71932130818840fc8fe9509cf50be8c64634f/nixos/modules/services/display-managers/default.nix#L216-L220

fufexan proposed two solutions here:

> If it's the former, I'll add an informational message in the `withUWSM` option warning users to enable displayManager. The other approach would be for us to set `XDG_DATA_DIRS` with a populated `desktops` entry ourselves.
