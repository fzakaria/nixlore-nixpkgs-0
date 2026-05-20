From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] john-data: init at 1.9.0-Jumbo-1-unstable-2026-06-07
Date: Wed, 20 May 2026 19:56:01 +0000
Message-ID: <522355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522355
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: **`john-data`** - the architecture-independent `*2john` conversion scripts that ship with John the Ripper (jumbo), split out of the core `john` package. Mirrors the `john` / `john-data` split done by Debian and [Kali](https://www.kali.org/tools/john/), and implements review feedback on #521623.

`john` keeps the binary and the compiled C helpers; `john-data` ships the interpreted Python/Perl `*2john` helpers (plus the config/rules data and bundled support trees they need) and the python/perl runtime closure they require. It reuses `john`'s `src`/`version` (single source of truth, so it stays in sync on updates) and only copies and wraps the scripts - there is no compilation.

Rebased onto current `master` after #530092; inherits `john`'s updated source (`1.9.0-Jumbo-1-unstable-2026-06-07`).

**Dependencies** were audited against the actual imports of every script at the pinned revision (upstream's `run/requirements.txt` is incomplete - e.g. it omits `dnspython`/`plyvel`/`scrypt`). Beyond the long-standing set this wires up `parsimonious`, `simplejson`, `ldap3`, `olefile` (upstream [PR #5931](https://github.com/openwall/john/pull/5931) dropped the bundled `olefile` copy), `dnspython`, `plyvel` and `scrypt`, and installs the bundled support trees scripts load relative to themselves: `protobuf/` (coinomi/multibit), `ccl_chrome_indexeddb/` (keplr - self-contained, bundles a pure-Python snappy), and `bip-0039/` (tezos wordlist data).

`aix2john.pl`, `pdf2john.pl` and `radius2john.pl` are skipped in favour of the equivalent `aix2john.py` / `pdf2john.py` / `radius2john.py`.

A handful of scripts remain non-functional only because their dependencies are not packaged in nixpkgs (`pysap` -> `pse2john.py`; `pytsk3` -> `fvde2john.py`; `bsddb3` -> `bitcoin2john.py`; `Data::Plist` -> `itunes_backup2john.pl`/`lion2john-alt.pl`; `SHA` -> `sha-test.pl`) - unchanged from the pre-split behaviour.

Related: #81418 (NixOS for pentesting).

> [!IMPORTANT]
> Stacked on #521623. The first commits here belong to that PR and drop out once it merges - **please merge #521623 first**, then this rebases onto `master`.

Verified: `nix-build -A john-data --no-out-link` succeeds (no compilation; scripts copied + wrapped); `nix-build -A john --no-out-link` still succeeds with no python/perl in its runtime closure. A run of every helper confirms only the unpackaged-dependency scripts above fail to load; everything else (including `pcap2john.py`, `keplr2john.py`, `bitwarden2john.py` and `tezos2john.py`) resolves its imports and data.

_Disclosure: this PR was prepared with AI assistance, per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy); all changes were reviewed and verified by the maintainer._

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522355
base-commit: 760e7ee2cb4673a2cb04ec0c0ab136cc00c582d4
