From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: run the notify script for systembus-notify alone
Date: Thu, 01 Oct 2026 20:44:04 +0000
Message-ID: <569022.r5385291470@nixpkgs.nixlore.dev>
In-Reply-To: <569022@nixpkgs.nixlore.dev>
References: <569022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569022#pullrequestreview-5385291470
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran the new `nixosTests.smartd` locally at 4ab2486 (x86_64-linux), since none of the CI checks runs it:

| | stock `smartd.nix` | this PR |
| --- | --- | --- |
| `nixosTests.smartd` from this PR | times out after 60 s | passes ("test script finished in 14.01s") |
| smartd after the restart | monitors `/dev/nvme0`, never runs the script | `Executing test of …/smartd-notify.sh to <nomailer>` |
| my config, `DEVICESCAN` line | `-a` | `-m <nomailer> -M exec …/smartd-notify.sh -a` |

For the stock column I removed only `ns.enable || `, which makes the file identical to master's `smartd.nix`. `-M test` is part of `notifyOpts` too, so the stock module drops the startup test alert along with `-M exec`.

I ran into this myself: I only use the system bus channel, so I currently write `-m <nomailer> -M exec` into `defaults.autodetected` by hand. The last row is my config with that directive replaced by `notifications.systembus-notify.enable = true`, evaluated against both modules (not run on the machine). The new test sets `autodetect = false`, so this covers the `DEVICESCAN` line as well.

#550343 adds the same `ns.enable` to that condition and also adds `nixos/tests/smartd.nix`, with a `notifySystembus` subtest. The two PRs conflict in `smartd.nix`, `all-tests.nix` and `nixos/tests/smartd.nix`, so whichever lands second needs a rebase. cc @h7x4

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

Reviewed-by: ferris-qq <ferris-qq@users.noreply.github.com>
