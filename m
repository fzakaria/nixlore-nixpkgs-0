From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd-calibration
Date: Sun, 03 Aug 2025 16:15:25 +0000
Message-ID: <430685.c3148526495@nixpkgs.nixlore.dev>
In-Reply-To: <430685@nixpkgs.nixlore.dev>
References: <430685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430685#issuecomment-3148526495
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/358042 introduced that flag globally.

Unfortunately since the data is extracted from a bootcamp file there is no way to workaround running without `--range`.

* https://github.com/NixOS/nixpkgs/blob/c96dbb72fca4cd80833e21f2985e5d90dce183e7/pkgs/by-name/fa/facetimehd-calibration/package.nix#L55
* https://github.com/NixOS/nixpkgs/blob/c96dbb72fca4cd80833e21f2985e5d90dce183e7/pkgs/by-name/fa/facetimehd-firmware/package.nix#L48

Not sure if #358042 shouldn't just be reverted? It already retries with `-C` before it was merged.

https://github.com/lolbinarycat/nixpkgs/blob/4d7a4fbd9f634d0c2f1e660d3981e965b3513466/pkgs/build-support/fetchurl/builder.sh#L50

Now the return code of `18` can't be reached because `-C, --continue-at <offset>` is already passed to the main revocation of `curl`.
