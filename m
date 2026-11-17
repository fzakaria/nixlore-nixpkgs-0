From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xgboost: 3.0.5 -> 3.4.2
Date: Tue, 17 Nov 2026 23:11:09 +0000
Message-ID: <589675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589675
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: [3.1.0](https://xgboost.readthedocs.io/en/stable/changes/v3.1.0.html), [3.2.0](https://xgboost.readthedocs.io/en/stable/changes/v3.2.0.html), [3.3.0](https://xgboost.readthedocs.io/en/stable/changes/v3.3.0.html), [3.4.0](https://xgboost.readthedocs.io/en/stable/changes/v3.4.0.html)

3.0.5 does not build with CCCL 3.5 (CUDA 13.5): [`device_helpers.cuh` uses `thrust::pair` and `thrust::make_reverse_iterator` without including their headers](https://github.com/dmlc/xgboost/blob/94bd7550a8a7ae92251ad897e682b04b39636573/src/common/device_helpers.cuh#L513-L609). Upstream moved to CCCL 3 in 3.2.0.

3.4.2 still fails in `src/common/quantile.cu`, so we apply the two fixes from upstream's `release_3.4.0` branch: dmlc/xgboost#12578 and dmlc/xgboost#12582.

[The Python package now builds with scikit-build-core](https://github.com/dmlc/xgboost/blob/fdf0888bedddbd444d72994d845c59b3ca182c5b/python-package/pyproject.toml#L2-L4) instead of hatchling.

We also skip the new tests that need a network socket or `/sys/devices/system/node`, which the sandbox does not have.

Assisted-By: Claude Opus 5.5

Ref: #587421

Also adds @81reap as a maintainer to help

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build --no-out-link -A xgboost -A python3Packages.xgboost
/nix/store/ggb6zpzbby7qyrafyz83pd6j346cf2a9-xgboost-3.4.2
/nix/store/8mdca5ka4m180vd02b9zhwmprzm52nzl-python3.14-xgboost-3.4.2

$ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A xgboostWithCuda
/nix/store/zhik2jxzlkmk34n2jxlzh3qh7x6p2wsd-xgboost-3.4.2
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```xgboost-smoke.py
import numpy as np
import xgboost

rng = np.random.default_rng(0)
features = rng.normal(size=(20000, 10))
labels = (features[:, 0] + features[:, 1] ** 2 > 1).astype(int)
train = xgboost.DMatrix(features[:16000], label=labels[:16000])
test = xgboost.DMatrix(features[16000:], label=labels[16000:])

for device in ["cpu", "cuda"]:
    parameters = {"objective": "binary:logistic", "tree_method": "hist", "device": device}
    booster = xgboost.train(parameters, train, num_boost_round=50)
    accuracy = ((booster.predict(test) > 0.5) == labels[16000:]).mean()
    print(f"xgboost {xgboost.__version__} on {device}: accuracy {accuracy:.3f}")
```
```bash
$ $(NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A cudaPackages.cuda_cuobjdump)/bin/cuobjdump --list-elf $(NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A xgboostWithCuda)/lib/libxgboost.so | grep -oE "sm_[0-9]+a?" | sort -uV | tr '\n' ' '
sm_75 sm_80 sm_86 sm_89 sm_90 sm_100 sm_103 sm_107 sm_120 sm_121 

$ nix-shell -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; mkShell { packages = [ (python3.withPackages (ps: [ ps.xgboost ])) ]; }' --run "python3 -I xgboost-smoke.py"
xgboost 3.4.2 on cpu: accuracy 0.991
xgboost 3.4.2 on cuda: accuracy 0.994
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
# the failure is a prexisting issue from mainline
$ nix-build --no-out-link https://github.com/NixOS/nixpkgs/archive/254df652c649d67c53fafd2dd6b8c9955df86e1c.tar.gz -A haskellPackages.xgboost-haskell

[...]

error: Cannot build '/nix/store/nah9dppxs9izj2yb3bkxm6dsacrvjmfq-xgboost-haskell-0.1.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2ixp0hq4dvdxcwhbg176y8xymg35cnrc-xgboost-haskell-0.1.0.0
         /nix/store/dh81qdcjx7wgcijrnxbjdnlxsg8sc8jf-xgboost-haskell-0.1.0.0-doc
       Last 25 log lines:
       >    |
       > 31 | instance PrimType DMatrix where
       >    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...
       >
       > [4 of 5] Compiling ML.DMLC.XGBoost.Rabit.FFI ( src/ML/DMLC/XGBoost/Rabit/FFI.hs, dist/build/ML/DMLC/XGBoost/Rabit/FFI.p_o )
       > [5 of 5] Compiling ML.DMLC.XGBoost  ( src/ML/DMLC/XGBoost.hs, dist/build/ML/DMLC/XGBoost.p_o )
       > Preprocessing executable 'xgb-agaricus' for xgboost-haskell-0.1.0.0...
       > Building executable 'xgb-agaricus' for xgboost-haskell-0.1.0.0...
       > [1 of 1] Compiling Main             ( examples/agaricus.hs, dist/build/xgb-agaricus/xgb-agaricus-tmp/Main.o )
       > [2 of 2] Linking dist/build/xgb-agaricus/xgb-agaricus
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x203): error: undefined reference to 'RabitGetWorldSize'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x57f): error: undefined reference to 'RabitGetWorldSize'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x594): error: undefined reference to 'RabitVersionNumber'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info+0x2f): error: undefined reference to 'XGBoosterSaveRabitCheckpoint'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o)(.text..LsbQh_info+0xc3): error: undefined reference to 'XGBoosterLoadRabitCheckpoint'
       > collect2: error: ld returned 1 exit status
       > ghc-9.10.3: `cc' failed in phase `Linker'. (Exit code: 1)
       > HasCallStack backtrace:
       >   collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
       >   toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
       >   throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:308:12 in exceptions-0.10.9-bbb6:Control.Monad.Catch
       >   throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:797:84 in exceptions-0.10.9-bbb6:Control.Monad.Catch
       >   onException, called at compiler/GHC/Driver/Make.hs:2983:23 in ghc-9.10.3-ba11:GHC.Driver.Make
       >
       >
       For full logs, run:
         nix log /nix/store/nah9dppxs9izj2yb3bkxm6dsacrvjmfq-xgboost-haskell-0.1.0.0.drv
```
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 589675 --no-shell --print-result

================================================================================
PR #589675: xgboost: 3.0.5 -> 3.4.2
================================================================================
Author: 81reap
Branch: 81reap:xgboost-3.4.2 -> NixOS:master
State: open
Status: Draft

Description:
----------------------------------------
Changelogs: [3.1.0](https://xgboost.readthedocs.io/en/stable/changes/v3.1.0.html), [3.2.0](https://xgboost.readthedocs.io/en/stable/changes/v3.2.0.html), [3.3.0](https://xgboost.readthedocs.io/en/stable/changes/v3.3.0.html), [3.4.0](https://xgboost.readthedocs.io/en/stable/changes/v3.4.0.html)

3.0.5 does not build with CCCL 3.5 (CUDA 13.5): [`device_helpers.cuh` uses `thrust::pair` and `thrust::make_reverse_iterator` without including their headers](https://github.com/dmlc/xgboost/blob/94bd7550a8a7ae92251ad897e682b04b39636573/src/common/device_helpers.cuh#L513-L609). Upstream moved to CCCL 3 in 3.2.0.

3.4.2 still fails in `src/common/quantile.cu`, so we apply the two fixes from upstream's `release_3.4.0` branch: dmlc/xgboost#12578 and dmlc/xgboost#12582.

[The Python package now builds with scikit-build-core](https://github.com/dmlc/xgboost/blob/fdf0888bedddbd444d72994d845c59b3ca182c5b/python-package/pyproject.toml#L2-L4) instead of hatchling.

We also skip the new tests that need a 

... (truncated)
----------------------------------------

Files changed (2 files):
  - pkgs/by-name/xg/xgboost/package.nix
  - pkgs/development/python-modules/xgboost/default.nix
================================================================================

-> Fetching eval results from GitHub actions
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs d2eb809772f9752199d8f1b882c31dc74d12a92e:refs/nixpkgs-review/0
remote: Enumerating objects: 10092, done.
remote: Counting objects: 100% (5694/5694), done.
remote: Compressing objects: 100% (2037/2037), done.
remote: Total 4509 (delta 3184), reused 3347 (delta 2215), pack-reused 0 (from 0)
Receiving objects: 100% (4509/4509), 1.69 MiB | 12.18 MiB/s, done.
Resolving deltas: 100% (3184/3184), completed with 436 local objects.
From github.com:NixOS/nixpkgs
 + 6a33b280e5df...d2eb809772f9 d2eb809772f9752199d8f1b882c31dc74d12a92e -> refs/nixpkgs-review/0  (forced update)
$ git worktree prune
$ git worktree add /home/reap/.cache/nixpkgs-review/pr-589675/nixpkgs d2eb809772f9752199d8f1b882c31dc74d12a92e
Preparing worktree (detached HEAD d2eb809772f9)
Updating files: 100% (55803/55803), done.
HEAD is now at d2eb809772f9 Merge d0e0fbc24260824b63563564a4c2c090411bd329 into a722b4ac97a17658c1cc41fe840e63d12fb4bf59
$ nix-eval-jobs --workers 11 --max-memory-size 2048 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/pr-589675/nixpkgs nixpkgs-overlays=/tmp/tmp7pr56rge' --no-allow-import-from-derivation --expr '(import /nix/store/y83fpy6as4h56rz6bpir7zm04sy6lcbn-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmprm9cna17; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'
$ nix build --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/pr-589675/nixpkgs nixpkgs-overlays=/tmp/tmp7pr56rge' --no-allow-import-from-derivation --no-link --keep-going --stdin --option build-use-sandbox relaxed
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: Cannot build '/nix/store/j3sswxsh2fbczgfsz12q2594m7kdxaiw-xgboost-haskell-0.1.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/46n35x7p741ggyxp8na77didmc7n8fmq-xgboost-haskell-0.1.0.0
         /nix/store/95c4xrc8a55rg21511l9lv61xp3yngiv-xgboost-haskell-0.1.0.0-doc
       Last 25 log lines:
       > 31 | instance PrimType DMatrix where
       >    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...
       >
       > [4 of 5] Compiling ML.DMLC.XGBoost.Rabit.FFI ( src/ML/DMLC/XGBoost/Rabit/FFI.hs, dist/build/ML/DMLC/XGBoost/Rabit/FFI.p_o )
       > [5 of 5] Compiling ML.DMLC.XGBoost  ( src/ML/DMLC/XGBoost.hs, dist/build/ML/DMLC/XGBoost.p_o )
       > Preprocessing executable 'xgb-agaricus' for xgboost-haskell-0.1.0.0...
       > Building executable 'xgb-agaricus' for xgboost-haskell-0.1.0.0...
       > [1 of 1] Compiling Main             ( examples/agaricus.hs, dist/build/xgb-agaricus/xgb-agaricus-tmp/Main.o )
       > [2 of 2] Linking dist/build/xgb-agaricus/xgb-agaricus
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x203): error: undefined reference to 'RabitGetWorldSize'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x57f): error: undefined reference to 'RabitGetWorldSize'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x594): error: undefined reference to 'RabitVersionNumber'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info+0x2f): error: undefined reference to 'XGBoosterSaveRabitCheckpoint'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o)(.text..LsaOZ_info+0x11d): error: undefined reference to 'XGDMatrixCreateFromFile'
       > /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o)(.text..Lsb3s_info+0xc3): error: undefined reference to 'XGBoosterLoadRabitCheckpoint'
       > collect2: error: ld returned 1 exit status
       > ghc-9.10.3: `cc' failed in phase `Linker'. (Exit code: 1)
       > HasCallStack backtrace:
       >   collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
       >   toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
       >   throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:308:12 in exceptions-0.10.9-bbb6:Control.Monad.Catch
       >   throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:797:84 in exceptions-0.10.9-bbb6:Control.Monad.Catch
       >   onException, called at compiler/GHC/Driver/Make.hs:2983:23 in ghc-9.10.3-ba11:GHC.Driver.Make
       >
       >
       For full logs, run:
         nix log /nix/store/j3sswxsh2fbczgfsz12q2594m7kdxaiw-xgboost-haskell-0.1.0.0.drv

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/589675
--------- Report for 'x86_64-linux' ---------
1 package failed to build:
haskellPackages.xgboost-haskell

10 packages built:
xgboost xgboostWithCuda python314Packages.xgboost python313Packages.xgboost python314Packages.pgmpy python314Packages.flyingsquid python313Packages.pgmpy python313Packages.flyingsquid python314Packages.syne-tune python313Packages.syne-tune

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-589675/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589675`
Commit: `d0e0fbc24260824b63563564a4c2c090411bd329`

---
### `x86_64-linux`
<details>
  <summary>❌ 1 package failed to build:</summary>
  <ul>
    <li>haskellPackages.xgboost-haskell</li>
  </ul>
</details>
<details>
  <summary>✅ 10 packages built:</summary>
  <ul>
    <li>xgboost</li>
    <li>xgboostWithCuda</li>
    <li>python314Packages.xgboost</li>
    <li>python313Packages.xgboost</li>
    <li>python314Packages.pgmpy</li>
    <li>python314Packages.flyingsquid</li>
    <li>python313Packages.pgmpy</li>
    <li>python313Packages.flyingsquid</li>
    <li>python314Packages.syne-tune</li>
    <li>python313Packages.syne-tune</li>
  </ul>
</details>


---
<details>
<summary>haskellPackages.xgboost-haskell</summary>
<pre>Preprocessing executable &#x27;xgb-agaricus&#x27; for xgboost-haskell-0.1.0.0...
Building executable &#x27;xgb-agaricus&#x27; for xgboost-haskell-0.1.0.0...
[1 of 1] Compiling Main             ( examples/agaricus.hs, dist/build/xgb-agaricus/xgb-agaricus-tmp/Main.o )
[2 of 2] Linking dist/build/xgb-agaricus/xgb-agaricus
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x203): error: undefined reference to &#x27;RabitGetWorldSize&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x57f): error: undefined reference to &#x27;RabitGetWorldSize&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoost_xgbTrain1_info+0x594): error: undefined reference to &#x27;RabitVersionNumber&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o):function xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmLT0AUb5frzzaLqpMwB8UrQl_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info+0x2f): error: undefined reference to &#x27;XGBoosterSaveRabitCheckpoint&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o)(.text..LsaOZ_info+0x11d): error: undefined reference to &#x27;XGDMatrixCreateFromFile&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o)(.text..Lsb3s_info+0xc3): error: undefined reference to &#x27;XGBoosterLoadRabitCheckpoint&#x27;
collect2: error: ld returned 1 exit status
ghc-9.10.3: `cc&#x27; failed in phase `Linker&#x27;. (Exit code: 1)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:308:12 in exceptions-0.10.9-bbb6:Control.Monad.Catch
  throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:797:84 in exceptions-0.10.9-bbb6:Control.Monad.Catch
  onException, called at compiler/GHC/Driver/Make.hs:2983:23 in ghc-9.10.3-ba11:GHC.Driver.Make

</pre>
</details>

$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-589675/nixpkgs
```
  - [x] [Package tests] at `passthru.tests`.
```bash
$ nix-build --no-out-link -A xgboost.tests
/nix/store/jw14m7cq2m15h2pw0g3v871y44kyzmh1-check-cmake-config-xgboost
/nix/store/2gl62shrp9b988kwy980rv6x0ijgnkcr-check-pkg-config-xgboost
```
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589675
base-commit: a722b4ac97a17658c1cc41fe840e63d12fb4bf59
