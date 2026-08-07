From: "chengjilai" <chengjilai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lx: init at 0.40.2
Date: Fri, 07 Aug 2026 13:51:43 +0000
Message-ID: <550184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550184
X-GitHub-Login: chengjilai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds **lx**, the CLI for [Lux](https://lux.lumen-labs.org) — "a luxurious package manager for Lua". It manages Lua toolchains (installing the right Lua version for a project, 5.1–5.5 and LuaJIT) and dependencies.

- `pkgs/by-name/lx/lx/package.nix`
- adds `chengjilai` to maintainers

## Things done

- Built successfully on `x86_64-linux` (via `callPackage`)
- Verified `lx --version` → `lux-cli 0.40.2`
- `nixfmt-rfc-style` formatted

Notes:
- `doCheck = false`: unit tests require network access (they download Lua from lua.org at test time), unavailable in the sandbox.
- `OPENSSL_NO_VENDOR = 1`: openssl-sys must use the system OpenSSL; its vendored build fails in the sandbox.

cc @lumen-oss

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550184
base-commit: 24ae63ad91e3563ed646a5ed851691c450808cf9
