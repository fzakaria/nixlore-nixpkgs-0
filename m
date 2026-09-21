From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiddl: init at 3.4.4
Date: Mon, 21 Sep 2026 20:02:59 +0000
Message-ID: <564947.r5271271539@nixpkgs.nixlore.dev>
In-Reply-To: <564947@nixpkgs.nixlore.dev>
References: <564947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564947#pullrequestreview-5271271539
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564947`
Commit: `ea9d9d0a4658c17316efd08df0011f3ad6b05337`

---
### `aarch64-darwin`

  ✅ 1 package built:

- tiddl

---

Built and ran on aarch64-darwin. Checks I did beyond the build:

- `bin/tiddl` is the only binary, so `mainProgram` is right
- The 8 entries in `dependencies` match `pyproject.toml` at v3.4.4 exactly, with nothing extra or missing
- `pytestCheckHook` really is running the suite: 104 passed
- v3.4.4 is the current release (v3.4.4a1 is a prerelease)
- Upstream license is Apache-2.0, and `writableTmpDirAsHomeHook` is doing real work, tests need a writable HOME

Leaving out `versionCheckHook` is correct here, for the record: `tiddl --version` returns `No such option: --version`, so it could not work.

One cosmetic point, entirely optional:

`license = lib.licensesSpdx."Apache-2.0"` is valid and I confirmed it evaluates identically to `lib.licenses.asl20` (`lib/meta.nix:390`), but the conventional spelling is far more common in the tree: 2317 files use `lib.licenses.asl20` against 1 using `lib.licensesSpdx`. Worth matching the local convention unless you are deliberately exercising the newer API.

Nothing blocking.

Reviewed-by: rhousand <rhousand@users.noreply.github.com>
