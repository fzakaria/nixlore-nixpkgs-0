From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Mon, 07 Sep 2026 13:58:59 +0000
Message-ID: <560590.c5571723277@nixpkgs.nixlore.dev>
In-Reply-To: <560590@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#issuecomment-5571723277
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like tests also stopped being built in 0.8.0 because their `cmake_dependent_option(YAML_CPP_BUILD_TESTS ...)` requires `BUILD_TESTING` to be explicitly passed in as true, while we default to only passing `-DBUILD_TESTING:BOOL=OFF` when `!doCheck`. Could you also add `(lib.cmakeBool "YAML_CPP_BUILD_TESTS" finalAttrs.finalPackage.doCheck)` to `cmakeFlags`?

---

Other than the above two issues, my spot testing of various packages I maintain / that looked important indicates this might be good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560590 --package mir --package calamares --package lomiri.lomiri-session --package lomiri.lomiri-system-settings-unwrapped --package mir_2_15 --package lomiri.hfd-service --package yaml-cpp --package miriway --package lomiri-qt6.deviceinfo --package openmw --package lomiri.qtmir --package qtcreator --package mongodb --package lomiri.lomiri-system-settings --package blender --package lomiri.deviceinfo --package krita --package lomiri.lomiri --package freecad --package starship-sf64 --package miracle-wm --package vtk`
Commit: `da2fd809c1aaf04040a1a0c87e98ef32687f74b7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- blender
- krita

  :white_check_mark: 20 packages built:

- calamares
- freecad
- lomiri-qt6.deviceinfo
- lomiri.deviceinfo
- lomiri.hfd-service
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.qtmir
- mir
- mir_2_15
- miracle-wm
- miriway
- mongodb
- openmw
- qtcreator
- starship-sf64
- vtk
- yaml-cpp

`blender` and `krita` both depend on `opencolorio`. Ran `.passthru.tests` for all successfully built packages.
