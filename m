From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC: expose $abi / project unit id in pasthru
Date: Sun, 07 Jun 2026 19:49:22 +0000
Message-ID: <529237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529237
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppose I want to get the location of the data files installed by a Haskell package in a Nix expression. For example, `ihaskell`:
```shell_session
$ nix build nixpkgs#haskellPackages.ihaskell.data
$ echo ./result-data/share/*/*/ihaskell-*
./result-data/share/ghc-9.10.3/x86_64-linux-ghc-9.10.3-21af/ihaskell-0.12.0.0
                    ^          ^                            ^ ${pname}
                    |          - ???
                    - ${targetPrefix}${haskellCompilerName}
```
I need to somehow build this entire path, and that middle component is a bit challenging, in particular, the `21af` part.

From what I understood, this is the `$abi` variable from:
```ghci
λ> import Distribution.Simple.InstallDirs
λ> datasubdir <$> defaultInstallDirs Distribution.Compiler.GHC False True
"$abi/$pkgid"
```
which, in turn, is `<arch>-<os>-<compilerId>` + optional `-<abiTag>`. I have everything in Nix, except for this mysterious ABI tag. The tag was introduced in #391889.

My proposal is to add it to `ghc.passthru`, next to `haskellCompilerName` and `targetPrefix` so that it becomes readily accessible from Nix.

Now, I am not really sure what the best way to get it would be. I could think of a couple of options:

1. ```
   $ ghc --info | grep 'Project Unit Id'
    ,("Project Unit Id","ghc-9.10.3-21af")
   ```
   but that requires running GHC, which, I am worrying, might break something for cross compilation.

2. ```
   $ basename $(dirname $(realpath $(command -v ghc)))/../lib/*/lib/package.conf.d/ghc-9*.conf
   ghc-9.10.3-21af.conf
   ```
   a bit clunky.

3. Write a Haskell program that will get it from `Distribution.Simple` (but again cross-compilation issues?).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529237
