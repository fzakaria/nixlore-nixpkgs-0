From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Typos in derivation attribute names
Date: Tue, 16 Jun 2026 18:22:48 +0000
Message-ID: <532401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532401
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By applying a simple levenstein distance scoring upon attributes onto ones with lower usage count, i found a bunch of suspicious things into our derivation :o

- This was inspired by the https://github.com/NixOS/nixpkgs/pull/532134 pr
from https://github.com/NixOS/nixpkgs/issues/205690.

Note: not all entries are subject to be typos! This need to be inspected closely. Result of `scorce_levenstein(<3, >50, distance<3)`:

- [ ] `dontPatchElf` (1 use) is distance 2 from `dontPatchELF` (885 use)
- [ ] `testFlags` (1 use) is distance 2 from `pytestFlags` (1703 use)
- [x] `lib-path` -
- [x] `fileName` -
- [x] `stripDeps` #532404
- [ ] `build_nr` (1 use) is distance 2 from `builder` (4951 use)
- [ ] `runtime-dependencies` (1 use) is distance 2 from `runtimeDependencies` (184 use)
- [ ] `disableIda` (2 use) is distance 2 from `disabled` (1126 use)
- [ ] `debName` (1 use) is distance 2 from `gemName` (1705 use)
- [x] `doBuild` -
- [x] `setuptools` -
- [ ] `vsVersion` (1 use) is distance 2 from `version` (101667 use)
- [ ] `vmHash` (1 use) is distance 2 from `mvnHash` (62 use)
- [ ] `apiDeps` (1 use) is distance 2 from `npmDeps` (538 use)
- [ ] `patch` (1 use) is distance 2 from `patches` (16566 use)
- [x] `doinstallCheck` #532405
- [x] `doCHeck` #532407
- [x] `buildinputs` #532409
- [x] `src1`, `src1` -
- [ ] `buildTarget` #532464
- [ ] `executables` (1 use) is distance 1 from `executable` (732 use)
- [ ] `version_` (1 use) is distance 1 from `version` (101667 use)
- [ ] `checkTargets` (1 use) is distance 1 from `checkTarget` (4167 use)
- [ ] `prodyVendor` #532418
- [ ] `subPackage` (2 use) is distance 1 from `subPackages` (1057 use)
- [x] `cargoCBuildFlags` -
- [x] `cargoCTestFlags` -
- [x] `installChechPhase` #532436
- [x] `confiugureFlags` #532443
- [x] `cargoDeps1`, `cargoDeps2`
- [x] `uname` -
- [ ] `donStrip` #541918
- [x] `enableParalleBuilding`
    - [x] #532440
	- [x] #532441
- [x] `pnpmDepsHash` -
- [x] `__darwinAlowLocalNetworking`: #532420
- [x] `dependecies` #532449
- [ ] `dependenciesk` #532462
- [x] `pytestFlag` #532437
- [x] `__structureAttrs` #532451
- [ ] `__structuredAttres` #532448
- [ ] `docCheck` #532458
- [x] `stictDeps` #532424
- [ ] `exec` (2 use) is distance 1 from `exes` (92 use)
- [x] `pnpmBuildScript` -
- [x] `systemd` -
- [ ] `imakeFlags` (1 use) is distance 1 from `cmakeFlags` (3186 use)
- [ ] `imakeFlags` (1 use) is distance 1 from `makeFlags` (4589 use)
- [ ] `imakeFlags` (1 use) is distance 1 from `qmakeFlags` (107 use)

For the interested, [here is the usage i recorded](https://gist.github.com/Sigmanificient/af93f7d6d206025189aef3bcce32b3ee):

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532401
