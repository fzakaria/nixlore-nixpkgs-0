From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluxcd: build with CGO_ENABLED=0 to match upstream
Date: Sat, 02 May 2026 04:59:06 +0000
Message-ID: <515746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515746
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flux's upstream Makefile and goreleaser config both build with
CGO_ENABLED=0. This produces a fully static binary and ensures
consistent behavior (ex. pure-Go DNS resolver) across all
platforms.

Confirmed the resulting binary is statically linked (patchelf reports
no .dynamic section). local checks/tests still pass.

Also confirmed old binaries were using cgo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515746
base-commit: 7911ee5c8ba4ad014ef2ded216773cb650f499c5
