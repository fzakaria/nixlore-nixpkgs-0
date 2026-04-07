From: "daschinmoy21" <daschinmoy21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] winboat: unpin buildGo125Module
Date: Tue, 07 Apr 2026 16:17:54 +0000
Message-ID: <507647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507647
X-GitHub-Login: daschinmoy21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ## Description of changes

  `winboat` failes to build (tested on `x86_64-linux`) because its
  `winboat-guest-server` subpackage cross-compiles a Windows binary and
  inherited `CGO_ENABLED=1` from the Go toolchain defaults.

  That caused the build to enter the MinGW cgo bootstrap path and fail with:

  - `loadinternal: cannot find runtime/cgo`
  - `cannot export _cgo_stub_export: symbol not defined`

  This change sets `CGO_ENABLED = 0;` in
  `pkgs/by-name/wi/winboat/guest-server.nix`, avoiding the broken cross-cgo
  path. After this change, `winboat` builds successfully and `winboat` launches
  as expected.

  ## Things done

  - Built on platform:
    - [x] x86_64-linux

  - Tested, as applicable:
    - [x] `nix-build -A winboat`
    - [x] Tested execution of the main binary (`./result/bin/winboat`)

  ## Pinging maintainers for review

  cc @Rexcrazy804 @ppom0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507647
base-commit: 25eb5380f3aadee1817c6da87d2a727b54da2156
