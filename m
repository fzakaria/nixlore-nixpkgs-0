From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: fix configuration path
Date: Tue, 28 Oct 2025 18:52:22 +0000
Message-ID: <451426.c3458021627@nixpkgs.nixlore.dev>
In-Reply-To: <451426@nixpkgs.nixlore.dev>
References: <451426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451426#issuecomment-3458021627
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I searched `nixpkgs` for both `/etc/xkb` and `/etc/X11/xkb`. Only the latter exists, either in the source or on my running NixOS system.

Those serve different purposes, though. See https://xkbcommon.org/doc/current/release-notes.html#libxkbcommon-100--2020-09-05 and https://xkbcommon.org/doc/current/user-configuration.html#user-config-locations:

- `/etc/xkb` allows users to register extra layouts e.g. using `environment.etc` NixOS option.
- I believe `/etc/X11/xkb` is meant to correspond to `/usr/share/X11/xkb`, though not sure if it is used, see next:

> That may be the case, but it doesn't match what NixOS is doing.

NixOS should not care about file system paths, as it is controlled through environment variable:

https://github.com/NixOS/nixpkgs/blob/d1983f34ae047e6137bb8125c585d4364efdd99c/nixos/modules/services/x11/extra-layouts.nix#L144
