From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: satisfactorymodmanager
Date: Sun, 31 Aug 2025 14:35:59 +0000
Message-ID: <437439.c3240189101@nixpkgs.nixlore.dev>
In-Reply-To: <437439@nixpkgs.nixlore.dev>
References: <437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437439#issuecomment-3240189101
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I was able to reproduce the build failure using `nix develop .#satisfactorymodmanager` and running the build command.

And after "bisecting" the PATH from a working and failing dev shell, I found that when I swapped the `wails` present in the failing `PATH` to the one in the working `PATH`, it started building again.

Though this doesn't mean `wails` itself is the problem (there were no changes to it):
the `wails` derivation wraps the `wails` executable with
`--prefix PATH : ${lib.makeLibararyPath [ pkg-config go stdenv.cc nodejs ]}` so the issue is with one of these packages (most likely `nodejs`)

I'll report back once I do some more digging.
