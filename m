From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shuck: init at 0.2.3
Date: Mon, 21 Sep 2026 19:22:33 +0000
Message-ID: <564243.c5766177663@nixpkgs.nixlore.dev>
In-Reply-To: <564243@nixpkgs.nixlore.dev>
References: <564243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564243#issuecomment-5766177663
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564243`
Commit: `98bb48bdcacbebc2e9ab09eb0499f411cc3adfe6`

---
### `aarch64-darwin`

  ✅ 1 package built:

- shuck

---

Built on aarch64-darwin and ran the binary; `shuck --version` reports 0.2.3. `bin/shuck` is the only output binary so `mainProgram` is right, `license = mit` matches upstream, v0.2.3 is the current tag, and `CHANGELOG.md` exists at that tag so the `meta.changelog` link resolves.

One suggestion on the test flags:
```nix
  cargoTestFlags = [
    # Skip flaky tests
    "--lib"
    ...
```
`--lib` drops every integration test, not just flaky ones. I dug into which ones actually fail. Building sandboxed (`--option sandbox true`) with `--lib` removed, exactly one of 132 fails:
```
check_watch_reruns_when_files_change ... FAILED
  crates/shuck-cli/tests/integration_test.rs:2322: watch mode did not rerun after file changes
test result: FAILED. 131 passed; 1 failed
```
It's a filesystem-watch timing test, so it is genuinely sandbox/timing sensitive. The instinct is right, just broader than it needs to be. Skipping only that test keeps the other 131 running:
```nix
  cargoTestFlags = [
    "--package"
    "shuck-cli"
  ];

  checkFlags = [
    # Watch-mode test is timing sensitive and fails in the sandbox
    "--skip=check_watch_reruns_when_files_change"
  ];
```
I built that sandboxed on aarch64-darwin and it passes. Worth considering, since the integration suite is where most of this tool's behaviour is actually covered. Not blocking either way.
