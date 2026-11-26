From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: 3.0.5 -> 3.4.2
Date: Thu, 26 Nov 2026 18:11:19 +0000
Message-ID: <589675.c7200157573@nixpkgs.nixlore.dev>
In-Reply-To: <589675@nixpkgs.nixlore.dev>
References: <589675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589675#issuecomment-7200157573
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About `haskellPackages.xgboost-haskell`:
```
> /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o)(.text..LsaOZ_info+0x11d): error: undefined reference to 'XGDMatrixCreateFromFile'
```
https://github.com/sighingnow/xgboost-haskell/issues/1

```
> /build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-LT0AUb5frzaLqpMwB8UrQl.a(FFI.o)(.text..Lsb3s_info+0xc3): error: undefined reference to 'XGBoosterLoadRabitCheckpoint'
```
Already seen in https://github.com/NixOS/nixpkgs/pull/561363#issuecomment-5591862679 https://github.com/NixOS/nixpkgs/pull/570094#issuecomment-6098403193
It keeps failing in Hydra on `unstable`: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.haskellPackages.xgboost-haskell.x86_64-linux, the latest successful jobs I can found in Hydra was on `release-24.11`: https://hydra.nixos.org/job/nixos/release-24.11/nixpkgs.haskellPackages.xgboost-haskell.x86_64-linux as other jobsets `25.05` `25.11` gives `This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.`
Its latest non-cached successful job was https://hydra.nixos.org/build/297838008 at that time `xgboost` is `2.0.3`: https://github.com/NixOS/nixpkgs/blob/edf1e5ae34a946776e6779f65aa263357282b944/pkgs/by-name/xg/xgboost/package.nix
I found a fork that supports `1.2.1`: https://github.com/collegevine/xgboost-haskell/pull/1
By digging updates on `xgboost`, seems it's failing since `2.1.4`: https://github.com/NixOS/nixpkgs/pull/386437#issuecomment-2692845866, but I can't run `nixpkgs-review` on that PR due to
```
$ nixpkgs-review --eval local --build-args=-L  
  From https://github.com/NixOS/nixpkgs
   * [new ref]             03432675649528f1261de3e3a1deb8b3851c5623 -> refs/nixpkgs-review/0
  https://github.com/NixOS/nixpkgs/pull/386437 failed to build: Failed to verify commit hash '03432675649528f1261de3e3a1deb8b3851c5623^2': fatal: Needed a single revision
```
I guess it's caused by the merge commit 03432675649528f1261de3e3a1deb8b3851c5623 has no `^2` aka the second parent commit as its PR got squash merged.
