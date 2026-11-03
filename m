From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: consider separating `CGO_ENABLED=0` from promises of static outputs
Date: Tue, 03 Nov 2026 19:24:07 +0000
Message-ID: <582800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582800
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the manual documents `CGO_ENABLED=0` as resulting in a fully static output: "When set to 0, the [cgo](https://pkg.go.dev/cmd/cgo) command is disabled. As a consequence, the build program can’t link against C libraries anymore, and the resulting binary is statically linked." This is an unusual behavior: if users need static binaries, they should be using `pkgsStatic`, not relying on the implicit behavior of an environment variable.

Promising this behavior has led to breakage in the past -- previous efforts to enable PIE by default had to be reverted, because doing so with `CGO_ENABLED=0` often requires using an external linker, which without extra effort means the binary becomes dynamically loaded. Separating the two would allow fixing this with less risk to breaking out-of-tree uses.

ref. #582185

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582800
