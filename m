From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plover: fix crashes, move to `python3Packages`, and expose under pkgs/by-name
Date: Sun, 26 Apr 2026 15:54:31 +0000
Message-ID: <512484.c4322414531@nixpkgs.nixlore.dev>
In-Reply-To: <512484@nixpkgs.nixlore.dev>
References: <512484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512484#issuecomment-4322414531
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches didn't look significantly different from the patches I had which I had tested and did work; guess something must have changed. I'll test it now.

EDIT: Works on my machine after a `sudo chmod 666 /dev/uinput` which is unfortunately currently necessary on Wayland. The startup crash is a case of a poor error message rather than something not working as intended, as it really does need permission to create virtual keyboards since it can't use X11's APIs and the Wayland APIs can't be used for this. Tested with `nix run github:ShamrockLee/nixpkgs/plover-by-name#plover_4`:

https://github.com/user-attachments/assets/1bc8ee49-a9ed-4d11-8664-87d7349fe5b1

IIRC KDE plasma has a feature (fcitx5) that means that this isn't necessary, but I'm pretty sure none of the other DEs (I use COSMIC) implement it. I opened https://github.com/opensteno/plover/issues/1744 but haven't got around to implementing it.
