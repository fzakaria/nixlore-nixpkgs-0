From: "n4kama" <n4kama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rqbit: add aws-lc to buildInputs
Date: Sun, 15 Nov 2026 09:45:36 +0000
Message-ID: <588523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588523
X-GitHub-Login: n4kama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rqbit fails to build: `aws-lc-sys` now builds against a system AWS-LC (`AWS_LC_SYS_USE_SYSTEM=1`, see #570938), and the package provides none:

```
AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
```

This adds `aws-lc` to `buildInputs` and makes `pkg-config` unconditional, the same pattern as `slumber` and `unftp`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested basic functionality of all binary files (`versionCheckHook`)
- [x] Fits CONTRIBUTING.md

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588523
base-commit: c9ca4423fcf24b2580a8c2070ba935c76bbdae49
