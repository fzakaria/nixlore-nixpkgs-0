From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Thu, 29 Jan 2026 18:47:24 +0000
Message-ID: <484013.c3819628840@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3819628840
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had no luck with btrfs, so I started looking into pnpm and I think I found some sort of race condition (?)

So, pnpm (v10.28.0) creates all the directories here: https://github.com/pnpm/pnpm/blob/v10.28.0/worker/src/start.ts#L197-L215

However, if any of the `fs.mkdirSync` calls fail, it stops creating the remaining directories as well. To test this theory, I [patched pnpm](https://github.com/diogotcorreia/dotfiles/commit/69e60951f2be935c7f1cd65ede45735d8a078223#diff-216656de4b492996eb2b00d14948c8aecd2fccc29d848fc5cdafebb797d2ec19) (~~btw, why are we getting it from npm instead of building from source?~~ ugh, seems like you'd need pnpm to build pnpm 🙃) and added some debug logs, which gave me this log on GHA:
```
HANDLING MESSAGE: init-store
HANDLING MESSAGE: readPkgFromCafs
HANDLING MESSAGE: readPkgFromCafs
[1AProgress: resolved [96m293[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
HANDLING MESSAGE: readPkgFromCafs
HANDLING MESSAGE: readPkgFromCafs
<repeated many times>
HANDLING MESSAGE: readPkgFromCafs
HANDLING MESSAGE: readPkgFromCafs
HANDLING MESSAGE: extract
[1AProgress: resolved [96m293[39m, reused [96m0[39m, downloaded [96m1[39m, added [96m0[39m
HANDLING MESSAGE: extract
FINISH HANDLING MESSAGE: extract
FINISH HANDLING MESSAGE: extract
HANDLING MESSAGE: extract
CREATING DIR /build/tmp.fnIj9xZOAv/v10/files/00
CREATING DIR /build/tmp.fnIj9xZOAv/v10/files/01
CREATING DIR /build/tmp.fnIj9xZOAv/v10/files/02
<truncated>
CREATING DIR /build/tmp.fnIj9xZOAv/v10/files/dc
CREATING DIR /build/tmp.fnIj9xZOAv/v10/files/dd
CREATING DIR /build/tmp.fnIj9xZOAv/v10/files/de
error creating dir Error: EEXIST: file already exists, mkdir '/build/tmp.fnIj9xZOAv/v10/files/df'
    at Object.mkdirSync (node:fs:1363:26)
    at initStore (/nix/store/isxzyd9rcsz6ik4074apl5x6dpjbsfxn-pnpm-10.28.0/libexec/pnpm/dist/worker.js:9888:28)
    at MessagePort.handleMessage (/nix/store/isxzyd9rcsz6ik4074apl5x6dpjbsfxn-pnpm-10.28.0/libexec/pnpm/dist/worker.js:9772:53)
    at [nodejs.internal.kHybridDispatch] (node:internal/event_target:845:20)
    at MessagePort.<anonymous> (node:internal/per_context/messageport:23:28) {
  errno: -17,
  code: 'EEXIST',
  syscall: 'mkdir',
  path: '/build/tmp.fnIj9xZOAv/v10/files/df'
}
FINISH HANDLING MESSAGE: init-store
```
This appears to happen because another part of the program has already started adding things into the files/index directories before `initStore` finishes (perhaps due to high I/O load?). While testing this locally, `init-store` is finished before any other message is handled, so the hash of the derivation is correct.

An easy fix in nixpkgs would be to create all the missing directories before creating the tarball, but perhaps this should also be reported upstream? What do you think?
