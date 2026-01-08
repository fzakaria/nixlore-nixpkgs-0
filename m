From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should stdenv's `runPhase` return the phase's exit code?
Date: Thu, 08 Jan 2026 11:06:21 +0000
Message-ID: <478041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478041
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, when using `nix-shell` to debug a derivation, using the `runPhase` function from `stdenv`'s builder will always return an exit code of 0, even if the actual phase failed. Some phases (e.g. `unpackPhase`) exit the shell directly, but some (e.g. `buildPhase`) do not even return an error exit code.

Since stdenv's builder uses bash's `errexit`, this isn't a problem for building packages. However, I've written [a few helpers/niceties](https://github.com/blokyk/nix-debug) for debugging builds, and it's a little frustrating to be unable to detect failed phases. There have been commits that aim to make the `nix-shell` debugging experience slightly nicer (e.g. #441897, which introduced `definePhases` to make it easier for users to know which phases to run), so I'm wondering if this would be an acceptable change? (And in general, I want to make sure I'm not missing anything here.)

Since this sort of change would probably trigger mass rebuilds, and I'm a very new contributor, I also wanted to open an issue to make sure that's okay, and what steps I could take, if any, to alleviate this (something to do with staging apparently? again i'd love some pointers).
```sh
$ nix-shell -E 'with import <nixpkgs> {}; stdenv.mkDerivation { name = "test"; buildPhase = "false"; }'
[nix-shell:~]$ runPhase buildPhase
Running phase: buildPhase
[nix-shell:~]$ echo $?
0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478041
