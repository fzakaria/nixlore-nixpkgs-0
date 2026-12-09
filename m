From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darling: re init at unstable-2026-06-09
Date: Wed, 09 Dec 2026 15:26:37 +0000
Message-ID: <548378.c7556116747@nixpkgs.nixlore.dev>
In-Reply-To: <548378@nixpkgs.nixlore.dev>
References: <548378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548378#issuecomment-7556116747
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails on master. `fuse2` has been removed from nixpkgs (#526161) and `fuse` now points to `fuse3`. Darling's `darling-dmg` submodule still requires `fuse2`, so configure fails:

```
-- Checking for module 'fuse'
--   No package 'fuse' found
CMake Error at .../FindPkgConfig.cmake:1243 (message):
  The following required packages were not found:

   - fuse

Call Stack (most recent call first):
  .../FindPkgConfig.cmake:1295 (_pkg_check_modules_internal)
  src/external/darling-dmg/CMakeLists.txt:122 (pkg_check_modules)
```

This is blocked on `fuse3` support in `darling-dmg`. See darlinghq/darling-dmg#108.
