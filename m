From: "mora-unie-youer" <mora-unie-youer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: All applications can't work with EGL since some update
Date: Sun, 24 Aug 2025 18:59:01 +0000
Message-ID: <436438.c3218305650@nixpkgs.nixlore.dev>
In-Reply-To: <436438@nixpkgs.nixlore.dev>
References: <436438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436438#issuecomment-3218305650
X-GitHub-Login: mora-unie-youer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, bisecting this is really painful, as Nix tries to compile everything by itself (it seems that binary cache for many commits in this range already gone)...

I'll try to somehow debug it further, without so many recompiles (Nix really wasted 3 hours just to compile itself, and do nothing on building system....)

If it's useful for someone, this is bisect log, that I got for now:
```
git bisect start
# status: waiting for both good and bad commits
# good: [c687b753ee1f6c18b53fe5302cdcbba085049498] cppcheck: 2.17.1 -> 2.18.0
git bisect good c687b753ee1f6c18b53fe5302cdcbba085049498
# status: waiting for bad commit, 1 good commit known
# bad: [46976b51b3f361529724049857ae31012f8b93e1] python3Packages.types-docutils: 0.21.0.20250604 -> 0.21.0.20250722 (#423725)
git bisect bad 46976b51b3f361529724049857ae31012f8b93e1
# good: [33d3d008a89c11d941605691a8289cb1abb1154f] python3Packages.constantdict: 2025.1.1 -> 2025.3 (#428289)
git bisect good 33d3d008a89c11d941605691a8289cb1abb1154f
# good: [3d0864ebfbd34d5b2c9933fb39ff5efb0ae4d3b7] ghidra-extensions.findcrypt: 3.0.6 -> 3.1.0 (#428349)
git bisect good 3d0864ebfbd34d5b2c9933fb39ff5efb0ae4d3b7
# bad: [39327c9c5e5161a4242f60a72ade6c93b6fe201d] system-config-printer: fix for gettext 0.25.1
```
