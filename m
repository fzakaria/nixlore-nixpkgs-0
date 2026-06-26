From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yugabyte: init at 2025.2.4.0
Date: Fri, 26 Jun 2026 16:54:26 +0000
Message-ID: <535738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535738
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Packages [YugabyteDB](https://www.yugabyte.com), a distributed SQL database (a frequently-requested counterpart to the already-packaged `cockroachdb`).

Like `cockroachdb`, building YugabyteDB from source is impractical in nixpkgs (it bundles its own LLVM, a PostgreSQL fork and ~70 third-party libraries), so this wraps the official upstream release tarball:

- Uses `autoPatchelfHook`. The binaries ship with `$ORIGIN`-relative rpaths into the bundled `lib/yb-thirdparty` directory and only need `glibc` + `libgcc_s` from the host (autopatchelf reports 0 unsatisfied dependencies).
- The two bundled OpenSSL provider modules carry an upstream build-time rpath containing patchelf's long padding placeholder, which trips up `autoPatchelfHook`; their rpath is rewritten to the bundled third-party dir.
- `yugabyted` runs `bin/post_install.sh` (a FIPS OpenSSL setup) on every `start` and aborts if it fails. Upstream's script writes into the install directory, which is read-only in the Nix store, so the FIPS config is generated at build time and the runtime script is replaced with a no-op.
- Exposes `yugabyted`, `yb-master`, `yb-tserver`, `yb-admin`, `yb-ts-cli`, `yb-ctl`, `ysqlsh`, `ycqlsh`.

Also adds a two-node NixOS VM test (`nixosTests.yugabyte`): a row written through node1's YSQL endpoint is read back through node2's YSQL endpoint, exercising the distributed SQL layer across machines.

### Things done

- Built `yugabyte` on `x86_64-linux` and verified the binaries run (`yb-master`/`yb-tserver --version`, `ysqlsh`, `yugabyted --help`), plus a manual single-node cluster with a full SQL write/read roundtrip.
- The two-node `nixosTests.yugabyte` passes (`nix-build -A nixosTests.yugabyte`).
- Tested, as applicable:
  - [x] NixOS test (`nixos/tests/yugabyte.nix`)
  - [x] Built on platform(s): x86_64-linux (aarch64-linux declared but not built locally)
- Ran `nixfmt` on the changed files.
- Added myself as maintainer.

> [!NOTE]
> aarch64-linux is declared in `platforms` (upstream ships an `el8-aarch64` tarball) but I have only built/tested on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535738
base-commit: ff677dc84022c4f440226d9e3a25101cab359be3
