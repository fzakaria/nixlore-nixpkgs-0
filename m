From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docker-runc
Date: Fri, 12 Sep 2025 10:31:24 +0000
Message-ID: <442275.c3284736214@nixpkgs.nixlore.dev>
In-Reply-To: <442275@nixpkgs.nixlore.dev>
References: <442275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442275#issuecomment-3284736214
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-unstable at 8eb28adfa3dc4de28e792e3bf49fcf9007ca8ac9 from Sept 5th. Cross compiled targets were working. 

nixos-unstable at ab0f3607a6c7486ea22229b92ed2d355f1482ee0 from Sept 10th. Cross compiled targets are failing.

The referenced change occurred in that window. So that was my first, unfortunately superficial, analysis.

```
git revert -m 1 43cf20f03201b836aee825ed60bdd0e4675ac457
nix build .#pkgsCross.aarch64-multiplatform.docker
```
Still results in the cross compilation failure mentioned in the report above. So we can discount that patch.
