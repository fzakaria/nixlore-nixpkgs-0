From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnumake: doesn't install `gmake` symlink
Date: Sun, 30 Nov 2025 13:51:16 +0000
Message-ID: <466390.c3592567031@nixpkgs.nixlore.dev>
In-Reply-To: <466390@nixpkgs.nixlore.dev>
References: <466390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466390#issuecomment-3592567031
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please feel free to ignore the above user `inthesquarehole` regarding any final decisions, they don't represent any level of authority in nixpkgs and have mostly trolled across a bunch of issues.

I didn't see any prior issues/discussions regarding adding the `g*` prefixes for gnu binaries, so I don't think there's a definitive yes/no there.

My main point was moreso that a quick solution to your issue might come about in some other way. (Even if `gmake` were to be added, it would take weeks before you can actually see the binary due to how mass rebuilds are handled; besides, you could easily run into this issue with any other binary.)


Pure shells are one option, but that may cause issues with some important envvars for your editor not being preserved. Another option might be to just set `PATH` in such a way in that the stuff from the system (presumably in `/usr/bin`, `/usr/local/bin`, ...) etc. is ignored, before entering the shell (though you may have to use the full path to the nix binary in that case).
