From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] kdePackages: various: split `doc` and `man` outputs (from `out`) for some applicable packages
Date: Thu, 11 Jun 2026 10:16:45 +0000
Message-ID: <528199.c4679509265@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199#issuecomment-4679509265
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethancedwards8 what such users would really benefit from is https://github.com/NixOS/nixpkgs/issues/164141. The last time I measured "why my NixOS system is much bigger than Arch" it was static libraries (and, well, hard links) as they tend to be much bigger than the shared libraries (e.g. the mentioned 89M vs 3.2M).

Another thing seem to be that NixOS uses strip -S (--strip-debug) instead of -s (--strip-all) which leaves the binaries bigger than they should be (and are on other distros). E.g. telegram-desktop went from 293M to 153M when I copied it from /nix/store and stripped with -s. And if one would download Arch's package, he will see that they have it around 130M. Who knows how much binaries with such big difference (~2x!) are in nixpkgs? Fixing those things will provide much more gain than splitting documentation...
