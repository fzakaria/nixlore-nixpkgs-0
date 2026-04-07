From: "daschinmoy21" <daschinmoy21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] retroshare: fix build with gcc 14 and newer cmake
Date: Tue, 07 Apr 2026 14:27:20 +0000
Message-ID: <507625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507625
X-GitHub-Login: daschinmoy21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #507584
### Cause
Starting with GCC 14, the C compiler implicitly defaults to `-std=c23`, making `bool` a reserved language keyword. The `openpgpsdk` submodule in `retroshare` historically used `bool` as a variable name, which triggered build failures during `packet-print.c` and `packet-parse.c` compilation.

Furthermore, once past the GCC 14 issues, the build failed configuring the `udp-discovery-cpp` submodule because its `CMakeLists.txt` strictly requested CMake `2.8`. Modern CMake in Nixpkgs dropped compatibility for `< 3.5`, resulting in configuration failures.

### Changes
- Rename `bool` variables in openpgpsdk to `bool_val` to resolve
  GCC 14 / C23 keyword compilation errors (Fixes #507584)
- Bump minimum required CMake version in udp-discovery-cpp from
  2.8 to 3.5 to fix configuration errors with newer CMake versions

## Things done

- Built on platform:
  - [x] x86_64-linux

- Tested, as applicable:
ran ```nix-build -A retroshare``` which builds successfully on NixOS 26.05.
- [x] Tested basic functionality of  binary in `./result/bin/`

Maintainer ping for review/testing: @Stekke

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507625
base-commit: 06a58900d1ad661b03b4371cae1a890365295b01
