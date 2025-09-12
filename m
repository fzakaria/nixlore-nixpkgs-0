From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: patch CMakeLists.txt so that the AF_XDP plugin builds
Date: Fri, 12 Sep 2025 13:27:30 +0000
Message-ID: <442342.r3216702811@nixpkgs.nixlore.dev>
In-Reply-To: <442342@nixpkgs.nixlore.dev>
References: <442342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442342#pullrequestreview-3216702811
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I thought the `af_xdp` issue was fixed in #402786, but trying to build that now still yields the same "no working libxdp found" error (@thillux? not sure if I just didn't check the build properly back then or if something changed somehow).

In any case the changes look good, but the two commits should be squashed into one & renamed to follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), and while you're at it also run the PR through `nix fmt`.

PS: `dontDisableStatic` [wasn't hallucinated](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-dontDisableStatic), just a vain attempt to fix the original "libxdp.a library not found" error. And it did at least *somewhat* work, VPP throws a different error with it in there...
