From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python13Packages.kivy: 2.3.1-unstable-2026-07-11 -> 2.3.2
Date: Sun, 29 Nov 2026 02:45:37 +0000
Message-ID: <592849.c7249629727@nixpkgs.nixlore.dev>
In-Reply-To: <592849@nixpkgs.nixlore.dev>
References: <592849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592849#issuecomment-7249629727
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use and run [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) so I can see if this is building correctly.

Here is nixpkgs-review output from my local machine
```
================================================================================
PR #592849: python13Packages.kivy: 2.3.1-unstable-2026-07-11 -> 2.3.2
================================================================================
Author: iofq
Branch: iofq:kivy_2_3_2 -> NixOS:master
State: open

Description:
----------------------------------------
Update kivy to 2.3.2

It appears that kivy uses a "release branch" style of versioning, meaning the `2.3.1-unstable-2026-07-11` commit this package was pinned to previously was actually ahead of `2.3.2` in some ways and contained some behavior that was intended to be a breaking change for 3.x.x, which is why this commit appears to be moving backwards in some ways.

Kivy supports Cython 3.0, but 3.2 appears to compile fine. 3.3 does not.

I also added myself as a maintainer as the current maintainer indicated they are no longer willing here: https://github.com/NixOS/nixpkgs/pull/541142. I will also likely be the maintainer of a yet-to-be-packaged application that depends on kivy (why I'm here)

## Things done

<!--
Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

Entries that cannot apply to your change may be left unchecked or removed if your summary reads better without them, for example NixOS tests when

... (truncated)
----------------------------------------

Files changed (2 files):
  - maintainers/maintainer-list.nix
  - pkgs/development/python-modules/kivy/default.nix

----------------------------------------
Diff preview (showing first 500 lines):
----------------------------------------

maintainers/maintainer-list.nix
───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

───────┐
12659: │
───────┘
│12659│    githubId = 7348004;                              │12659│    githubId = 7348004;
│12660│    name = "Benjamin Levy";                          │12660│    name = "Benjamin Levy";
│12661│  };                                                 │12661│  };
│     │                                                     │12662│  iofq = {
│     │                                                     │12663│    github = "iofq";
│     │                                                     │12664│    githubId = 38452426;
│     │                                                     │12665│    name = "iofq";
│     │                                                     │12666│    email = "iofq@10110110.xyz";
│     │                                                     │12667│  };
│12662│  iogamaster = {                                     │12668│  iogamaster = {
│12663│    email = "iogamastercode+nixpkgs@gmail.com";      │12669│    email = "iogamastercode+nixpkgs@gmail.com";
│12664│    name = "IogaMaster";                             │12670│    name = "IogaMaster";

pkgs/development/python-modules/kivy/default.nix
───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

───┐
4: │
───┘
│  4 │  buildPythonPackage,                                 │  4 │  buildPythonPackage,
│  5 │  fetchFromGitHub,                                    │  5 │  fetchFromGitHub,
│  6 │  pkg-config,                                         │  6 │  pkg-config,
│  7 │  cython,                                             │    │
│    │                                                      │  7 │  cython_3_2,
│  8 │  docutils,                                           │  8 │  docutils,
│  9 │  setuptools,                                         │  9 │  setuptools,
│ 10 │  kivy-garden,                                        │ 10 │  kivy-garden,

────┐
26: │
────┘
│ 26 │                                                      │ 26 │
│ 27 │buildPythonPackage (finalAttrs: {                     │ 27 │buildPythonPackage (finalAttrs: {
│ 28 │  pname = "kivy";                                     │ 28 │  pname = "kivy";
│ 29 │  version = "2.3.1-unstable-2026-07-11";              │ 29 │  version = "2.3.2";
│ 30 │  pyproject = true;                                   │ 30 │  pyproject = true;
│ 31 │                                                      │ 31 │
│ 32 │  src = fetchFromGitHub {                             │ 32 │  src = fetchFromGitHub {
│ 33 │    owner = "kivy";                                   │ 33 │    owner = "kivy";
│ 34 │    repo = "kivy";                                    │ 34 │    repo = "kivy";
│ 35 │    rev = "d8e642fec15894ce338b0c9773c3f58b41b75f09"; │    │
│ 36 │    hash = "sha256-i+4qsCIWOddfkw4fseHyTZRj29cdPX84u↴ │    │
│    │                                       …aPMORE6Gp4="; │    │
│    │                                                      │ 35 │    tag = finalAttrs.version;
│    │                                                      │ 36 │    hash = "sha256-NUgKBUABQg1UUZgdRnaLwkVVVuPkIcuVz↴
│    │                                                      │    │                                       …YsAORLID0M=";
│ 37 │  };                                                  │ 37 │  };
│ 38 │                                                      │ 38 │
│ 39 │  postPatch = ''                                      │ 39 │  postPatch = ''
│ 40 │    substituteInPlace pyproject.toml \                │ 40 │    substituteInPlace pyproject.toml \
│ 41 │      --replace-fail "setuptools~=82.0.0" "setuptool↴ │ 41 │      --replace-fail "setuptools~=69.2.0" "setuptool↴
│    │                                                …s" \ │    │                                                …s" \
│ 42 │      --replace-fail "wheel~=0.47.0" "wheel" \        │ 42 │      --replace-fail "wheel~=0.44.0" "wheel" \
│ 43 │      --replace-fail "cython>=0.29.1,<=3.2.0" "cytho↴ │ 43 │      --replace-fail "cython>=0.29.1,<=3.0.11" "cyth↴
│    │                                                …n" \ │    │                                               …on" \
│ 44 │      --replace-fail "packaging~=26.0" packaging      │ 44 │      --replace-fail "packaging>=24.0,<26" packaging
│ 45 │  ''                                                  │ 45 │  ''
│ 46 │  + lib.optionalString stdenv.hostPlatform.isLinux '' │ 46 │  + lib.optionalString stdenv.hostPlatform.isLinux ''
│ 47 │    substituteInPlace kivy/lib/mtdev.py \             │ 47 │    substituteInPlace kivy/lib/mtdev.py \

──────────────────────────────────────┐
50: buildPythonPackage (finalAttrs: { │
──────────────────────────────────────┘
│ 50 │                                                      │ 50 │
│ 51 │  build-system = [                                    │ 51 │  build-system = [
│ 52 │    setuptools                                        │ 52 │    setuptools
│ 53 │    cython                                            │    │
│    │                                                      │ 53 │    cython_3_2
│ 54 │  ];                                                  │ 54 │  ];
│ 55 │                                                      │ 55 │
│ 56 │  nativeBuildInputs = [                               │ 56 │  nativeBuildInputs = [

───────────────────────────────────────┐
126: buildPythonPackage (finalAttrs: { │
───────────────────────────────────────┘
│ 126│    description = "Library for rapid development of ↵ │ 126│    description = "Library for rapid development of ↵
│    │hardware-accelerated multitouch applications";        │    │hardware-accelerated multitouch applications";
│ 127│    homepage = "https://github.com/kivy/kivy";        │ 127│    homepage = "https://github.com/kivy/kivy";
│ 128│    license = lib.licenses.mit;                       │ 128│    license = lib.licenses.mit;
│ 129│    maintainers = with lib.maintainers; [ risson ];   │ 129│    maintainers = with lib.maintainers; [ iofq ];
│ 130│  };                                                  │ 130│  };
│ 131│})                                                    │ 131│})
----------------------------------------
================================================================================

No GitHub token provided via GITHUB_TOKEN variable.
Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs 6ad605d2f97f603f3403be3225022aabfa991965:refs/nixpkgs-review/0
remote: Enumerating objects: 14665, done.
remote: Counting objects: 100% (10143/10143), done.
remote: Compressing objects: 100% (2397/2397), done.
remote: Total 14665 (delta 9323), reused 7746 (delta 7746), pack-reused 4522 (from 2)
Receiving objects: 100% (14665/14665), 7.71 MiB | 13.12 MiB/s, done.
Resolving deltas: 100% (9813/9813), completed with 775 local objects.
From https://github.com/NixOS/nixpkgs
 + 1cb57d52e32d...6ad605d2f97f 6ad605d2f97f603f3403be3225022aabfa991965 -> refs/nixpkgs-review/0  (forced update)
$ git worktree prune
$ git worktree add /home/e/.cache/nixpkgs-review/pr-592849/nixpkgs 057e1512245411c0c86db527977b053de8119ede
Preparing worktree (detached HEAD 057e15122454)
Updating files: 100% (56078/56078), done.
HEAD is now at 057e15122454 opengist: 1.15.3 -> 1.16.0 (#594379)
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 5 --max-memory-size 2048 --no-instantiate --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/e/.cache/nixpkgs-review/pr-592849/nixpkgs nixpkgs-overlays=/tmp/tmpv10ouygk' --no-allow-import-from-derivation --expr 'import /nix/store/2b86rgkcj710iyxijskrniyb2jb30s2l-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
$ git checkout 6ad605d2f97f603f3403be3225022aabfa991965
Previous HEAD position was 057e15122454 opengist: 1.15.3 -> 1.16.0 (#594379)
HEAD is now at 6ad605d2f97f Merge 1d16715be429f9d60d7e88d2b2915d2b3656e275 into 057e1512245411c0c86db527977b053de8119ede
$ nix-eval-jobs --workers 5 --max-memory-size 2048 --no-instantiate --meta --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/e/.cache/nixpkgs-review/pr-592849/nixpkgs nixpkgs-overlays=/tmp/tmpv10ouygk' --no-allow-import-from-derivation --expr 'import /nix/store/2b86rgkcj710iyxijskrniyb2jb30s2l-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
--------- Impacted packages on 'x86_64-linux' ---------
7 packages updated:
nsz oxyromon python313Packages.kivy (2.3.1-unstable-2026-07-11 → 2.3.2) python3.13-nsz python314Packages.kivy (2.3.1-unstable-2026-07-11 → 2.3.2) python3.14-nsz sideband

$ nix-eval-jobs --workers 5 --max-memory-size 2048 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/e/.cache/nixpkgs-review/pr-592849/nixpkgs nixpkgs-overlays=/tmp/tmpv10ouygk' --no-allow-import-from-derivation --expr '(import /nix/store/2b86rgkcj710iyxijskrniyb2jb30s2l-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmp_ojpmd1r; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'
$ nix build --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/e/.cache/nixpkgs-review/pr-592849/nixpkgs nixpkgs-overlays=/tmp/tmpv10ouygk' --no-allow-import-from-derivation --no-link --keep-going --stdin --option build-use-sandbox relaxed
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[1/14/16 built, 287 copied (3.5 GiB), 753.4 MiB DL] building oxyromon-0.25.0 (buildPhase):
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/592849
--------- Report for 'x86_64-linux' ---------
6 packages built:
python314Packages.kivy nsz python313Packages.kivy oxyromon python313Packages.nsz sideband

```
