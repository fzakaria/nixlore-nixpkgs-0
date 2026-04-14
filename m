From: "cheerfulScumbag" <cheerfulScumbag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?kdePackages.dolphin-plugins:_build_failure_=E2=80=94_cannot_fin?= =?utf-8?q?d_DolphinVcs_cmake_package?=
Date: Tue, 14 Apr 2026 21:21:15 +0000
Message-ID: <510105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510105
X-GitHub-Login: cheerfulScumbag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`kdePackages.dolphin-plugins` (version 25.12.3) fails to build because CMake cannot find the `DolphinVcs` package configuration file.

This breaks `nixos-rebuild switch` for any system with `services.desktopManager.plasma6.enable = true`, since `dolphin-plugins` is pulled in automatically by the Plasma 6 module.

## Steps to reproduce

1. Enable Plasma 6: `services.desktopManager.plasma6.enable = true;`
2. Run `nixos-rebuild switch`

## Error log

```
CMake Error at CMakeLists.txt:48 (find_package):
  By not providing "FindDolphinVcs.cmake" in CMAKE_MODULE_PATH this project
  has asked CMake to find a package configuration file provided by
  "DolphinVcs", but CMake did not find one.

  Could not find a package configuration file provided by "DolphinVcs" with
  any of the following names:

    DolphinVcsConfig.cmake
    dolphinvcs-config.cmake

  Add the installation prefix of "DolphinVcs" to CMAKE_PREFIX_PATH or set
  "DolphinVcs_DIR" to a directory containing one of the above files.  If
  "DolphinVcs" provides a separate development package or SDK, be sure it has
  been installed.

-- Configuring incomplete, errors occurred!
```

## Root cause

`dolphin-plugins` requires `dolphin` (which provides the `DolphinVcs` CMake config) as a build input, but it appears this dependency is not being correctly propagated.

## Workaround

Exclude `dolphin-plugins` from the Plasma 6 package set:

```nix
environment.plasma6.excludePackages = with pkgs.kdePackages; [
  dolphin-plugins
];
```

## Metadata

- **Channel:** nixpkgs unstable (NixOS 26.05)
- **Package:** `kdePackages.dolphin-plugins` 25.12.3
- **Derivation:** `/nix/store/wi0lxah7l41d4ca74dfvaijkcs1wdqya-dolphin-plugins-25.12.3.drv`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510105
