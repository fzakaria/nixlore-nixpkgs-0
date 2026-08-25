From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: coerced testScript merging
Date: Tue, 25 Aug 2026 04:16:11 +0000
Message-ID: <556124.c5405042868@nixpkgs.nixlore.dev>
In-Reply-To: <556124@nixpkgs.nixlore.dev>
References: <556124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556124#issuecomment-5405042868
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an easy way to do this for _all_ tests? I only checked `.#nixosTests.nix-serve`--which is why I targeted the master branch (drv is unchanged)

Yes, you could use `nix-eval-jobs --workers 30 --select 'r: r.tests' --force-recurse --option allow-import-from-derivation false nixos/release.nix` (you may want to adjust the `--workers` argument accordingly, depending on eg. how much memory you have available), which is similar to how Hydra evaluates them.

Just ran it with this very change (resulting in 4345 tests across `aarch64-linux` and `x86_64-linux`), comparing its output with the parent commit. 193 jobs resulted in different derivation hashes, but all of them were related to the `nixpkgs` source path changing (eg. `binary-cache` uses `nixos/modules/installer/cd-dvd/channel.nix`, which copies current `nixpkgs` to the store), which I verified using `nix-diff`.

While at it, I also reviewed the change more thoroughly (particularly to check whether `lib.functionArgs` is correctly taken into account) and it looks good to me.

Adding to merge queue, given that it doesn't break existing tests and it correctly merges the definitions.

Nitpick: You didn't tick "fits contributing and AI policy", but given that I'd have done this change very similarly (eg. I'd have used `inherit (config) containers;` and changed a few attribute names) and most of the changed lines are shuffling code around, I think it's fine to merge regardless.
