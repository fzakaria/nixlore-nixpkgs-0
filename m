From: "chuckorde" <chuckorde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ctranslate2: Fails to build on nixos-unstable due to CMake version incompatibility
Date: Tue, 07 Oct 2025 21:55:53 +0000
Message-ID: <449671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449671
X-GitHub-Login: chuckorde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description:

When enabling a package that depends on ctranslate2 (such as open-webui) on a system tracking nixos-unstable, the build fails with a CMake version error.

Steps to Reproduce:

 1. Use nixpkgs revision 8913c168d1c56dc49a7718685968f38752171c3b or later on the nixos-unstable branch.
 2. In a NixOS configuration, enable a service that depends on ctranslate2. For example:
 1     services.open-webui.enable = true;
 3. Run sudo nixos-rebuild switch.

Expected behavior:

The package should build successfully.

Actual behavior:

The build fails with the following error during the configuration of ctranslate2:

  1  CMake Error at third_party/cpu_features/CMakeLists.txt:1 (cmake_minimum_required):
  2   Compatibility with CMake < 3.5 has been removed from CMake.
  3
  4   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  5   to tell CMake that the project requires at least <min> but has been updated
  6   to work with policies introduced by <max> or earlier.
  7
  8   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
  9
 10
 11 -- Configuring incomplete, errors occurred!

Notify maintainers:

@NixOS/nixos-maintainers

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449671
