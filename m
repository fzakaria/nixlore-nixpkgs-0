From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Sat, 17 Jan 2026 03:10:49 +0000
Message-ID: <480468.r3673417827@nixpkgs.nixlore.dev>
In-Reply-To: <480468@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#pullrequestreview-3673417827
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff mostly looks good, but:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480468 --additional-package nixosTests.mediawiki.sqlite`
Commit: `71c31d9c5ab424063adbb0eb77c85a480ab3c1cb`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.mediawiki.sqlite

---

Error logs: `x86_64-linux`

nixosTests.mediawiki.sqlite
<pre>machine: (finished: waiting for unit phpfpm-mediawiki.service, in 22.78 seconds)
machine: must succeed: curl -fL http://localhost/
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0
machine #   0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0
machine # curl: (22) The requested URL returned error: 500
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     page = machine.succeed(&quot;curl -fL http://localhost/&quot;)
!!!
!!! RequestedAssertionFailed: command `curl -fL http://localhost/` failed (exit code 22)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>
