From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Fri, 05 Jun 2026 01:52:08 +0000
Message-ID: <528088.c4627444993@nixpkgs.nixlore.dev>
In-Reply-To: <528088@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#issuecomment-4627444993
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a difference in cross compilation between this PR and branch `master`, with this attribute:

```
nix eval -f. pkgsCross.aarch64-multiplatform.qt6Packages.mlt
```

This is due to:

https://github.com/NixOS/nixpkgs/blob/fcfb4d2c1c245579fd415206be15147f3778629d/pkgs/top-level/qt6-packages.nix#L89-L91

However this difference in derivation hash will cease to exist once https://github.com/NixOS/nixpkgs/pull/528168 will be merged. Hence I'm confident that the combination of all `qt{5,6}-packages.nix` related PRs I sent will improve things without breaking cross compilation.
