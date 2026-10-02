From: "opdavies" <opdavies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hns: set meta.mainProgram
Date: Fri, 02 Oct 2026 20:40:12 +0000
Message-ID: <569573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569573
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Motivation**

`lib.getExe` requires `meta.mainProgram`. Downstream users referencing the `hns` binary via `lib.getExe` currently get this evaluation warning:

> Package "hns-1.1.0" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated...

Set `meta.mainProgram = "hns"` so `lib.getExe` resolves without the warning.

**Things done**

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable
  - [x] Ran the binary against a minimal test scenario (verifies the warning goes away via `nix eval`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569573
base-commit: 768aa1e230ee8b45cdde2bb58e6d1fafba73a7c2
