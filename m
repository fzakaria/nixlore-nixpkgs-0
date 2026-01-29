From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Thu, 29 Jan 2026 01:36:51 +0000
Message-ID: <484013.c3814859466@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3814859466
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your efforts!

> Maybe there's a better way for what you're asking specifically, but adding [breakpointHook](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/breakpoint.section.md) to nativeBuildInputs is nice for debugging.

Unfortunately this doesn't seem to work for hash mismatches, only for build failures.

> You should get the same result with `nix run nixpkgs#nix-info -- -m`.

```
runner@runnervmymu0l$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-1018-azure, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - nixpkgs: `not found`
```

> I can't check this out locally after cloning the repo, I'll try https://github.com/diogotcorreia/dotfiles/commit/e0c05f5ef260117d0804391d412861133a7d827c instead with discord-nordis package as you said this is affected too.

Yeah, the commit I mentioned was from a PR, so it isn't available anymore 😅 The equivalent commit is https://github.com/diogotcorreia/dotfiles/commit/c5e3bfa3604288122a8b9f8f2705172821496ccd

> (I wonder if it was network related, for example the npm registry was silently misbehaving?)

That would be concerning, but certainly a possibility.

---

I have also tried to reproduce it again, this time by running the full host rebuild but setting the pnpmDeps `hash` to `""`, and the build failed with an unexpected hash: https://github.com/diogotcorreia/dotfiles/actions/runs/21461507746/job/61814834469
Weirdly enough, I couldn't reproduce this when disabling the cache, so that might be involved.
With the [debug I added](https://github.com/diogotcorreia/dotfiles/commit/b614591b51d49eaa3f525cbf2463601c68013124), the failure created an artifact with the (incorrectly) built `pnpmDeps` package: https://github.com/diogotcorreia/dotfiles/actions/runs/21461507746/artifacts/5297028020

First thing I could notice is that the checksum of `pnpm-store.tar.zst` is different (obviously):
```
0c7c8992bfe973f7d1010fb172f02c5994fa6d1cee3fd46aeafe47b43d126667  pnpm-store.tar.zst (expected)
0af4a5fb4c9f6b48f90660d11bf0bf67a0fb2c6805556ae26a8a4799b16b78ef  pnpm-store.tar.zst (from gha)
```

Using `diff -r`, it seems like a bunch of index dirs are missing (`/tmp/pnpm-store` is the expected store, `./Unpack-9914` is from GHA):

```
diff -r /tmp/pnpm-store/ ./Unpack-9914/
Only in /tmp/pnpm-store/v10/index: 85
Only in /tmp/pnpm-store/v10/index: 89
Only in /tmp/pnpm-store/v10/index: 8c
Only in /tmp/pnpm-store/v10/index: 8d
Only in /tmp/pnpm-store/v10/index: 95
Only in /tmp/pnpm-store/v10/index: 98
Only in /tmp/pnpm-store/v10/index: 9a
Only in /tmp/pnpm-store/v10/index: 9b
Only in /tmp/pnpm-store/v10/index: 9e
Only in /tmp/pnpm-store/v10/index: 9f
Only in /tmp/pnpm-store/v10/index: a4
Only in /tmp/pnpm-store/v10/index: ab
Only in /tmp/pnpm-store/v10/index: ac
Only in /tmp/pnpm-store/v10/index: ad
Only in /tmp/pnpm-store/v10/index: b3
Only in /tmp/pnpm-store/v10/index: b8
Only in /tmp/pnpm-store/v10/index: b9
Only in /tmp/pnpm-store/v10/index: ba
Only in /tmp/pnpm-store/v10/index: bb
Only in /tmp/pnpm-store/v10/index: bf
Only in /tmp/pnpm-store/v10/index: c3
Only in /tmp/pnpm-store/v10/index: c4
Only in /tmp/pnpm-store/v10/index: c8
Only in /tmp/pnpm-store/v10/index: cc
Only in /tmp/pnpm-store/v10/index: d1
Only in /tmp/pnpm-store/v10/index: d3
Only in /tmp/pnpm-store/v10/index: d7
Only in /tmp/pnpm-store/v10/index: da
Only in /tmp/pnpm-store/v10/index: dc
Only in /tmp/pnpm-store/v10/index: dd
Only in /tmp/pnpm-store/v10/index: e2
Only in /tmp/pnpm-store/v10/index: ea
Only in /tmp/pnpm-store/v10/index: f1
Only in /tmp/pnpm-store/v10/index: f2
Only in /tmp/pnpm-store/v10/index: f6
Only in /tmp/pnpm-store/v10/index: f9
Only in /tmp/pnpm-store/v10/index: ff
```

Weirdly enough, these appear to be a subset of the empty index directories:

```
$ find . -type d -empty | sort
./02
./08
./0c
./0d
./10
./12
./16
./1b
./1f
./20
./21
./23
./24
./2a
./2c
./2f
./33
./37
./3b
./3c
./3d
./3e
./40
./41
./50
./51
./53
./55
./56
./57
./5c
./5e
./5f
./71
./72
./73
./76
./77
./79
./7d
./80
./81
./85
./89
./8c
./8d
./95
./98
./9a
./9b
./9e
./9f
./a4
./ab
./ac
./ad
./b3
./b8
./b9
./ba
./bb
./bf
./c3
./c4
./c8
./cc
./d1
./d3
./d7
./da
./dc
./dd
./e2
./ea
./f1
./f2
./f6
./f9
./ff
```

I'm really not sure what is going on here 😅 But I can investigate further tomorrow now that we have a bit more information.
