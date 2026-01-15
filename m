From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 13:30:38 +0000
Message-ID: <480141.c3754837712@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3754837712
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When CI tries to build the docs tests it failes with a weird fetcher error:

https://github.com/NixOS/nixpkgs/actions/runs/21031985076/job/60470081430?pr=480141#step:10:47

```
error: Cannot build '/nix/store/f4h6638q6m0ardx9y875jga2ab67qbaq-source-salted-bdkkpviaq89r.drv'.
       > aiohttp.client_exceptions.ConnectionTimeoutError: Connection timeout to host https://www.gnu.org/software/coreutils/manual/html_node/cat-invocation.html

nix-build-uncached: nix build failed: exit status 1
```

The URL it's fetching _is_ accessible: https://www.gnu.org/software/coreutils/manual/html_node/cat-invocation.html

---

Testing locally I can reproduce the issue both on master and this PR.

To be extra conservative, I used `nix-build-uncahced` from the previous pinned nixpkgs:

```
$ git worktree add ../pinned --detach ee09932cedcef15aaf476f9343d1dea2cb77e261
$ fish_add_path -a (nix-build ../pinned -A nix-build-uncached --no-out-link)/bin
```

Then I tried to build ci's `manual-nixpkgs-tests` attr on master and this PR:

```
$ nix-build-uncached ci -A manual-nixpkgs-tests
```

I also tried building the test against the old pinned nixpkgs:
```
$ nix-build --dry-run ci --arg nixpkgs ../pinned -A manual-nixpkgs-tests
```

The workflow job runs when `matrix.builds` contains `manual-nixpkgs-tests`:
https://github.com/NixOS/nixpkgs/blob/d33c3268f23bee61110697f6f7774a0082a7e137/.github/workflows/build.yml#L95-L97

Which is true for the aarch64-linux run:
https://github.com/NixOS/nixpkgs/blob/d33c3268f23bee61110697f6f7774a0082a7e137/.github/workflows/build.yml#L41-L45

So maybe me testing locally on an x86_64-linux system is throwing me off.

Regardless, the fact that this job fails in my local testing, fails in this PR, but is successful for other PRs currently open is very confusing.
