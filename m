From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] angr-management: 9.2.154 -> 10.0.4
Date: Thu, 27 Aug 2026 20:35:12 +0000
Message-ID: <554851.c5444907566@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851#issuecomment-5444907566
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to get the angr ecosystem back into a working state on nixpkgs, since it currently fails to build on master.

Is there anything I can do to help get this merged @fabaff?

Additionally, @rhelmot, as the angr expert, please let me know if you have any concerns with this PR.  On #487341, you mentioned using `importCargoLock` (probably as you do [here](https://github.com/angr/angr-dev/blob/b5577b770f2737bb72df361d78005525e85304d4/nix/overlay.nix#L54)). I tested it, but nixpkgs CI sets `allow-import-from-derivation = false`, so it cannot read `Cargo.lock` from the fetched angr source. Avoiding that would require adding a copy of `Cargo.lock` to nixpkgs, so I kept `fetchCargoVendor` instead.
