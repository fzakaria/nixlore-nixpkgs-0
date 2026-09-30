From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.restic: check that ExecStart is generated
Date: Wed, 30 Sep 2026 12:19:59 +0000
Message-ID: <564192.r5366035169@nixpkgs.nixlore.dev>
In-Reply-To: <564192@nixpkgs.nixlore.dev>
References: <564192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564192#pullrequestreview-5366035169
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this. A job with nothing to run does end up with an empty `ExecStart`, so catching it at eval time makes sense.

The condition is narrower than what actually produces `ExecStart`, though. `ExecStart` is the backup command plus `pruneCmd` plus `checkCmd` ([restic.nix#L453-L464](https://github.com/NixOS/nixpkgs/blob/6cb205c37b7c0c39b643163d1b7721b5f9bc0913/nixos/modules/services/backup/restic.nix#L453-L464)), so a job that only prunes or only checks has a working service today, and this assertion rejects it. `nixosTests.restic` has such a job: `remoteprune` sets only `repository`, `passwordFile` and `pruneOpts` ([tests/restic.nix#L187-L191](https://github.com/NixOS/nixpkgs/blob/6cb205c37b7c0c39b643163d1b7721b5f9bc0913/nixos/tests/restic.nix#L187-L191)), and the test starts it twice ([#L334-L339](https://github.com/NixOS/nixpkgs/blob/6cb205c37b7c0c39b643163d1b7721b5f9bc0913/nixos/tests/restic.nix#L334-L339)). With this PR the test no longer evaluates:

```
error:
       Failed assertions:
       - services.restic.backups.remoteprune: please set one of `command`, `paths` or `dynamicFilesFrom`.
```

I evaluated seven jobs against the module on master, this PR, and this PR with the condition suggested inline (x86_64-linux, module swapped in with `disabledModules`; master differs from this PR's base only in the `initialize` script):

| job | master | this PR | suggested |
|---|---|---|---|
| `paths`, `command` or `dynamicFilesFrom` | ok | ok | ok |
| only `pruneOpts` | ok: `unlock`, `forget --prune` | assertion fails | ok |
| only `runCheck = true` | ok: `check` | assertion fails | ok |
| only `checkOpts` (`runCheck` defaults to true) | ok: `check` | assertion fails | ok |
| nothing set (your case) | empty `ExecStart` | assertion fails | assertion fails |

With the suggested condition, `nixosTests.restic` evaluates and passes (run locally, "test script finished in 93.51s", with `remoteprune` started twice). My own config (one job with `paths`, `pruneOpts` and `runCheck`) gives the same system with all three versions.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
