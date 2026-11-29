From: "oscar370" <oscar370@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Sun, 29 Nov 2026 00:05:16 +0000
Message-ID: <444543.c7247865663@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-7247865663
X-GitHub-Login: oscar370
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reproducer: `proton-ge-bin` (GE-Proton11-1) with Guild Wars 2, on NixOS 26.05 with `nix.optimise.automatic = true`.

Symptoms: no audio, a black character select screen, and a hang on exit.

`winepulse.drv` and `winealsa.drv` in the store path were hardlinked. After deleting the path and fetching it again with optimisation disabled, the game works. A copy of the store path without hardlinks also works; one with hardlinks doesn't.

Since Proton and GE-Proton 11.x are based on Wine 11.0, `proton-ge-bin` is still affected.
