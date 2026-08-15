From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 15 Aug 2026 02:58:11 +0000
Message-ID: <510274.r4942569340@nixpkgs.nixlore.dev>
In-Reply-To: <510274@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#pullrequestreview-4942569340
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost there! The build failure was just from missing `version` and `src` in `fetchPnpmDeps`. Without `src`, the fetcher has nothing to unpack, so it fails everywhere, nothing to do with your server. With that fixed, basically everything else is polish.

To save you another round of applying suggestions by hand, I checked out your branch, fixed that, and then applied a few other minor clean ups. If you [grab the patch here](https://github.com/connor-grady/nixpkgs/commit/da46f5ab5be6621bfb7d04f8ea6b508c57fefc61), apply it, and amend the commit, you should be good to go:

```bash
curl -L https://github.com/connor-grady/nixpkgs/commit/da46f5ab5be6621bfb7d04f8ea6b508c57fefc61.patch | git apply -3 -
git commit -a --amend --no-edit
git push --force-with-lease
```

A couple things of note that I changed:
- updated `fetcherVersion = 4` as @SuperSandro2000 rightly pointed out, and updated `pnpmDeps.hash` to match
- dropped `proxyVendor` and updated the `vendorHash` to match
- moved the `frontend` derivation into `passthru`. I realized that my recommendation last time to move it into the let-binding for the main derivation was still a bit ugly. Hopefully everyone agrees this is a lot better
- fixed the perms on `update.sh` so that it's actually executable
- added a `grep` check on `version` in `update.sh`, mirroring the `appDate`/`gitHash` ones
- various other minor adjustments. Happy to explain if any are unclear

With these changes everything builds correctly and both tests pass on my x86_64-linux machine.
