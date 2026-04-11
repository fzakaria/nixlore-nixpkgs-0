From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] miranda: use gcc14Stdenv to fix build
Date: Sat, 11 Apr 2026 23:23:44 +0000
Message-ID: <509128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509128
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 15 defaults to C23 which rejects K&R C. Using `-std=gnu17` works around C23 but triggers an ICE (SSA corruption) at `-O2`. Use `gcc14Stdenv` to avoid both.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509128
base-commit: 7ec48afe7a1ecd1d9da4dae3382aee35e0c6d0ee
