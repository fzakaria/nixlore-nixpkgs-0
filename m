From: "pyle" <pyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container: flake build out-links relative .tmp, so concurrent builds in same cwd race
Date: Sat, 21 Nov 2026 10:47:54 +0000
Message-ID: <562850.c7061474369@nixpkgs.nixlore.dev>
In-Reply-To: <562850@nixpkgs.nixlore.dev>
References: <562850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562850#issuecomment-7061474369
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this on a host with two flake containers, each updated by its own hourly systemd timer running `nixos-container update <name> --refresh`. Both services ran with the default working directory `/`, so they shared `/.tmp`. Over about 10 days the two containers' profiles alternated between each other's systems, and every run reported success:
```console
$ ls -l /nix/var/nix/profiles/per-container/a/
system-88-link -> /nix/store/…-nixos-system-b-26.11.20260916.b1b8759
system-89-link -> /nix/store/…-nixos-system-a-26.11.20260904.801bef6
system-90-link -> /nix/store/…-nixos-system-b-26.11.20260916.b1b8759
system-91-link -> /nix/store/…-nixos-system-a-26.11.20260904.801bef6
```
Every run "succeeds" because `.tmp` is never removed: `$systemPath` is reassigned to the store path before the cleanup, so `unlink("$systemPath.tmp")` targets `/nix/store/<hash>-<name>.tmp` and the real `./.tmp` stays, as a GC root for an old system. On that host it was still there:
```console
$ ls -l /.tmp
/.tmp -> /nix/store/…-nixos-system-b-26.11.20260916.b1b8759
```
The declarative path looks exposed too: `container@`'s preStart runs `nixos-container update "$INSTANCE"` from `/` when a flake container's profile doesn't exist yet, so two such containers starting together would share `/.tmp`. I haven't tested that one.

I reproduced it on master (93a9ed0) with a NixOS VM test using two stub container flakes and a `nix` wrapper on `PATH` that holds a run after `nix build`, to fix the interleaving:
```console
subtest: deterministic: A reads B's out-link and installs B's system
machine: update a: rc=0
machine: profile a -> /nix/store/…-system-b-gen3
machine: update b: rc=0
machine: profile b -> /nix/store/…-system-b-gen3
subtest: realistic: concurrent updates with no delay, as two timers firing together
machine: realistic runs: 40, runs with a swapped profile: 1, failed updates: 0
```
Draft PR: #591238. It builds straight into the container's profile with `nix build --no-link --profile`, so there is no out-link at all, and adds the test as `nixosTests.containers-flake-update`.

Disclosure: I used Claude Code (Claude Opus 5.5) to investigate this and to write the fix and test; I reviewed them and ran the test.
