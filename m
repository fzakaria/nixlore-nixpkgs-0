From: "pfassina" <pfassina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: brlaser and allegro (lutris) - CMake compatibility error
Date: Tue, 07 Oct 2025 19:42:13 +0000
Message-ID: <449623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449623
X-GitHub-Login: pfassina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Multiple packages fail to build in nixos-unstable with CMake compatibility errors. The error message is:
```
CMake Error at CMakeLists.txt:X (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.
  
  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
  
  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
## Affected Packages

- **brlaser** (printer driver)
- **allegro** (dependency of lutris gaming platform)

## Steps to Reproduce

Using nixos-unstable commit `7df7ff7d8e00218376575f0acdcc5d66741351ee` (Oct 1, 2025):
```nix
# In configuration.nix or home.nix
services.printing.drivers = [ pkgs.brlaser ];
# or
home.packages = [ pkgs.lutris ];
```
Then run:
```bash
nixos-rebuild build --flake .
```
## Expected Behavior

Packages should build successfully.

## Actual Behavior

Build fails with CMake compatibility error.

## Workaround

Pinning nixpkgs to commit `e9f00bd893984bc8ce46c895c3bf7cac95331127` (Sept 27, 2025) allows both packages to build successfully.

## System Information

- **NixOS version**: 25.11 (unstable)
- **Working commit**: e9f00bd893984bc8ce46c895c3bf7cac95331127 (Sept 27)
- **Broken commit**: 7df7ff7d8e00218376575f0acdcc5d66741351ee (Oct 1)

## Additional Context

This appears to be related to CMake version changes between these commits. The packages have `cmake_minimum_required` values lower than 3.5, which newer CMake versions no longer support.

Related: #411720 (CMake update request)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449623
