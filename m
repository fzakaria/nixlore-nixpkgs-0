From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] catimg: use proper patch for cmake 4 compatibility
Date: Thu, 09 Oct 2025 09:24:59 +0000
Message-ID: <450222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450222
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace CMAKE_POLICY_VERSION_MINIMUM workaround from #449906 with a proper patch that updates the CMakeLists.txt to require CMake 3.10.

## Changes

- Removes the `cmakeFlags` workaround
- Adds a proper patch file that updates `cmake_minimum_required(VERSION 2.8)` to `cmake_minimum_required(VERSION 3.10)`
- Patches the source instead of working around the issue at build time

## Rationale

This approach is preferred as it:
- Fixes the issue at the source level
- Can be carried as a patch until merged upstream
- Follows the recommendations from #445447

## Testing

- [x] Built successfully with `nix-build -A catimg`
- [x] Patch has been submitted upstream: https://github.com/posva/catimg/pull/73

Fixes #449801
Supersedes #449906

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450222
base-commit: 004e1e03d90b74414f856d9ed3f4b828666d80e9
