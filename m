From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {xorg-server,xvfb}: refactor, move to pkgs/by-name, and rename from xorg.xorgserver
Date: Sat, 08 Nov 2025 19:37:50 +0000
Message-ID: <446052.c3506826680@nixpkgs.nixlore.dev>
In-Reply-To: <446052@nixpkgs.nixlore.dev>
References: <446052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446052#issuecomment-3506826680
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build should work now, someone please test @NixOS/darwin-maintainers .

The problem was that my `darwinOtherX` was wrong.
I compared the `drvAttrs` with `env NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix eval --impure .#pkgsCross.aarch64-darwin.xorg-server.passthru.darwinOtherX.drvAttrs | sed -e 's/«error: infinite recursion encountered»/null/g' -e 's/«derivation //g' -e 's/»//g' | xargs -0 nix eval --json --expr | jq`
and other than some list reordering and the `hardeningDisable` removing the drvAttrs doesn't change now.
