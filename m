From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cifs-utils: split bin, dev & man outputs
Date: Mon, 26 Jan 2026 09:44:47 +0000
Message-ID: <482338.c3798691280@nixpkgs.nixlore.dev>
In-Reply-To: <482338@nixpkgs.nixlore.dev>
References: <482338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482338#issuecomment-3798691280
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By looking at `git grep cifs-utils` I see mainly usages of the binaries in it, which use `lib.getBin`, `lib.getExe` or alike. The only package that uses `cifs-utils.dev` is `sssd` which still correctly finds the only header found in it (and builds fine afterwards). Hence I think this should be good to go.

`python314Packages.sss` fails on Hydra too, due to a dependency.
