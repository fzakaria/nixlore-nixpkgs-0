From: "lapo-luchini" <lapo-luchini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mcommander: init at 6.1.0
Date: Thu, 15 Oct 2026 07:30:53 +0000
Message-ID: <574321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321
X-GitHub-Login: lapo-luchini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add **mcommander** (aka "mc6"): a fork of GNU Midnight Commander maintained by the
blue-panels project, adding panel plugins (samba, ftp, arc, s3, mongo, sqlite,
shell-link, sftp), an embedded terminal (`--enable-mcterm`), Lua plugins, and mcstruct.

- Upstream: https://github.com/blue-panels/mcommander
- Version: 6.1.0, built from the upstream release tarball (already bootstrapped:
  contains `configure` and `mc-version.h`, so no autotools bootstrap is needed)
- Build flags/deps mirror the project's own `packaging/arch/PKGBUILD.in`
- Similar fixes to those applied to `mc` were ported after checking the fork's
  sources (coreutils `rm` path substitution, explicit `PERL=` flag), plus a split
  `man` output and a `passthru.updateScript` against upstream GitHub releases
- New file: `pkgs/by-name/mc/mcommander/package.nix` (RFC 140 layout,
  `strictDeps = true` and `__structuredAttrs = true` per NPV-164/NPV-166)
- New maintainer: `lapo` (Lapo Luchini <lapo@lapo.it>) — separate commit

**Automation disclosure ([AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)):**
the commits were authored with assistance from an LLM-based coding tool
(`opencode`, model `glm-5.3-flash`), disclosed on each via an
`Assisted-by: opencode (model glm-5.3-flash)` trailer; the result was reviewed,
tested and approved by the human submitter.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
  - commit messages follow the conventions (`mcommander: ...`, `maintainers: add lapo` as a separate commit)
  - formatted with nixfmt (treefmt)
  - `strictDeps = true` and `__structuredAttrs = true` for the new package (nixpkgs-vet NPV-164 / NPV-166)
- [x] Tested using sandboxing (`nix-build`) on Linux x86_64
- [x] Tested execution: `./result/bin/mcommander --version` prints `M-Commander v6.1.0`
  (installs `mcommander`, `mc6`, `mcstruct`, `mview`, `mctree`, `mdiff`, `mcedit6`)
- [x] Eval / CI green: added 1 package, rebuilds linux: 1, darwin: 0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574321
base-commit: c113e351ebab4b11ba05f603d1fe8964d5def610
