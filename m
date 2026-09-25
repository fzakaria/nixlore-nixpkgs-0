From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: QML cachegen
Date: Fri, 25 Sep 2026 15:30:20 +0000
Message-ID: <463706.c5834996286@nixpkgs.nixlore.dev>
In-Reply-To: <463706@nixpkgs.nixlore.dev>
References: <463706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463706#issuecomment-5834996286
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

carrying the observations from #436698 to here for discoverability: it seems the parallelism influences the likelihood of hitting this nodeterminism: `--cores 4` tends to give the same results as hydra.

comparing the intermediate cpp code generated from qml between builds that fail and builds that succeed helps diagnose the issue. Sadly this folder disappears after a successful/matching build, so you have to either catch it in /var/nix/builds while the build is still running or temporarily apply the patch from https://github.com/NixOS/nix/issues/14608 to your nix.
