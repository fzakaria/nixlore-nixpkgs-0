From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: 1.152.0 -> 1.161.0
Date: Sat, 11 Apr 2026 20:06:21 +0000
Message-ID: <506451.c4230098666@nixpkgs.nixlore.dev>
In-Reply-To: <506451@nixpkgs.nixlore.dev>
References: <506451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506451#issuecomment-4230098666
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ambroisie and @06kellyjac,

I've updated this to 1.159.0 and took the chance to make update.sh a bit more resilient.

Semgrep recently shifted their Linux platform tags and started bundling shared libraries (dylibs/so) inside their wheels. I've updated the script to be a bit smarter, it now pulls the platform and Python wheel tags directly from the PyPI JSON API and syncs them in common.nix.

On the build side, I adjusted semgrep-core.nix to preserve the original bin/libs layout from the wheel. This fixes a BrokenPipeError that was hitting Darwin (where it needs those dylibs at a relative path) and I've used appendAutoPatchelfSearchPath to keep it functional on Linux.

Since these tags and layouts seem to change every few releases lately, I thought this automation was the way to go. Let me know if you think this is the right move or if you'd prefer I just keep things hardcoded and simple.
