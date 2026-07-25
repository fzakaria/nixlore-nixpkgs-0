From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/i18n/input-method: disallow gtk{2,3}.dev in closure
Date: Sat, 25 Jul 2026 22:44:08 +0000
Message-ID: <544689.r4780354419@nixpkgs.nixlore.dev>
In-Reply-To: <544689@nixpkgs.nixlore.dev>
References: <544689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544689#pullrequestreview-4780354419
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixosTests.installed-tests.ibus` is already failing on `release-26.05` for me

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544689 --package nixosTests.installed-tests.ibus --package nixosTests.fcitx5`
Commit: `9aaa2caa858d27a3087c99efd1672107e3ceb463`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.installed-tests.ibus

  :white_check_mark: 1 test built:

- nixosTests.fcitx5

---

nixosTests.installed-tests.ibus
<pre>1..1
# Start of ibus tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
ok 1 /ibus/factory
# slow test /ibus/factory executed in 1.02 secs
# End of ibus tests
PASS: ibus/ibus-factory.test
SUMMARY: total=15; passed=13; skipped=0; failed=2; user=3.1s; system=1.3s; maxrss=84188
FAIL: ibus/ibus-compose-locales.test (Child process exited with code 158)
FAIL: ibus/xkb-latin-layouts.test (Child process exited with code 255)

!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 2, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `gnome-desktop-testing-runner  -d &#x27;/nix/store/q7xfkz94fsqvp6w5531jnh26q59f0pcq-ibus-1.5.33-installedTests/share&#x27;` failed (exit code 2)
cleanup
kill QemuMachine (pid 12)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/v9xb07wmdqxmb4qnjxjcckzs4ixviyvf-python3-3.13.14/bin/python3.13)
(finished: cleanup, in 0.15 seconds)</pre>

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
