From: "aron-w" <aron-w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: setuid use of bubblewrap is not supported in this build
Date: Sat, 23 May 2026 20:27:12 +0000
Message-ID: <523200.c4526449111@nixpkgs.nixlore.dev>
In-Reply-To: <523200@nixpkgs.nixlore.dev>
References: <523200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523200#issuecomment-4526449111
X-GitHub-Login: aron-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is  [ `programs/steam.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/steam.nix#L87) switches Steam’s FHS wrapper to setuid `bwrap` when `gamescopeSession.enable && gamescope.capSysNice`. 

And Bubblewrap intentionally moved away from setuid mode (https://github.com/containers/bubblewrap/releases/tag/v0.11.2)

I am disabling `capSysNice` for now.
