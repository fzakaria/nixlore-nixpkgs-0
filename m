From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] tandoor-recipes: 2.6.0 -> 2.6.4
Date: Mon, 06 Apr 2026 18:18:36 +0000
Message-ID: <506525.r4063677319@nixpkgs.nixlore.dev>
In-Reply-To: <506525@nixpkgs.nixlore.dev>
References: <506525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506525#pullrequestreview-4063677319
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

One test failure but it is not new, it's already present on `release-25.11`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506525 --additional-package tandoor-recipes.tests`
Commit: `6b30b96d187a48da1e498273daa5cce5369254ca`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tandoor-recipes.tests.tandoor-recipes-media

  :white_check_mark: 3 packages built:

- tandoor-recipes
- tandoor-recipes.tests.tandoor-recipes
- tandoor-recipes.tests.tandoor-recipes-script-name

---

Error logs: `x86_64-linux`

tandoor-recipes.tests.tandoor-recipes-media
<pre>machine # [   39.262457] gunicorn[1004]: [2026-04-06 18:15:12 +0000] [1004] [INFO] Booting worker with pid: 1004
machine: (finished: waiting for unit tandoor-recipes.service, in 40.37 seconds)
machine: waiting for TCP port 8080 on localhost
machine # Connection to localhost (127.0.0.1) 8080 port [tcp/http-alt] succeeded!
machine: (finished: waiting for TCP port 8080 on localhost, in 0.05 seconds)
machine: must succeed: curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;
machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0  0      0   0      0   0      0      0      0           00:01              0  0      0   0      0   0 0
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 19, in &lt;module&gt;
!!!     machine.succeed(f&quot;curl --head {db_path} | grep \&quot;HTTP/1.1 404 Not Found\&quot;&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
