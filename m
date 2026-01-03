From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Sat, 03 Jan 2026 23:00:01 +0000
Message-ID: <475922.c3707428498@nixpkgs.nixlore.dev>
In-Reply-To: <475922@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#issuecomment-3707428498
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fifth commit was due to a `regenerate-hackage-packages.sh` failure. In [this line](https://github.com/NixOS/nixpkgs/blob/haskell-updates/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh#L23) of `regenerate-transitive-broken-packages.sh`, it will fail with: `error: access to absolute path '/nix/var/nix/profiles/per-user/root/channels-2-link' is forbidden in restricted mode`. I added a `NIX_PATH=nixpkgs=.` to the front to make it work. 

Can you reproduce this failure with `regenerate-hackage-packages.sh` / `regenerate-transitive-broken-packages.sh`, or is this an issue on my end?
