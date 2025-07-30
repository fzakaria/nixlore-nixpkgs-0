From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: Add mainProgram
Date: Wed, 30 Jul 2025 19:43:10 +0000
Message-ID: <429533.c3137609407@nixpkgs.nixlore.dev>
In-Reply-To: <429533@nixpkgs.nixlore.dev>
References: <429533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429533#issuecomment-3137609407
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

> Packages like e2fsprogs that have multiple executables, none of which can be considered the main program, should not set meta.mainProgram.

> Packages which are not primarily used for a single executable do not need to set meta.mainProgram.

After taking a look at https://github.com/coldfix/udiskie/wiki/Usage

I don't think `udiskie` executable can be considered the mainProgram. It's just the daemon, you likely won't even use it outside a systemd service.

The main utility of meta.mainProgram is the ability to directly run the program by using nix run, ie `nix run nixpkgs#udiskie`. We wouldn't even be able to mount using nix run directly, nor unmount.

> The main reason I suggested adding this is because the most common use I have for udiskie is to run the tray icon

In a Nix file, you can use `lib.getExe' udiskie "udiskie-mount"` if you want.
