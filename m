From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprland: split withSystemd into withSystemd & withUWSM
Date: Wed, 04 Mar 2026 20:40:56 +0000
Message-ID: <496640.c4000153561@nixpkgs.nixlore.dev>
In-Reply-To: <496640@nixpkgs.nixlore.dev>
References: <496640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496640#issuecomment-4000153561
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd leave the package as is and provide a wrapper to optionally remove the uwsm session file. Fiddling with flags means recompiling the entire package just to remove a file.

I've tried to see whether overriding with `overrideAttrs(_: _: { passthru.providedSessions = ["hyprland"]; })` did anything, but it seems the displayManager code that builds the `desktops` package only uses that to check the existence of the sessions listed, while linking the entire `*sessions` dir.

https://github.com/NixOS/nixpkgs/blob/8c809a146a140c5c8806f13399592dbcb1bb5dc4/nixos/modules/services/display-managers/default.nix#L31-L36
