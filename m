From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tandoor-recipes: 2.6.6 -> 2.6.9
Date: Mon, 20 Apr 2026 03:48:43 +0000
Message-ID: <511579.c4277697729@nixpkgs.nixlore.dev>
In-Reply-To: <511579@nixpkgs.nixlore.dev>
References: <511579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511579#issuecomment-4277697729
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511579 --package tandoor-recipes.passthru.tests`
Commit: `ea423d4630adca14ea4f281ee3916fe7e1765115`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tandoor-recipes.passthru.tests.tandoor-recipes-media

  :white_check_mark: 2 packages built:

- tandoor-recipes.passthru.tests.tandoor-recipes
- tandoor-recipes.passthru.tests.tandoor-recipes-script-name

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tandoor-recipes.passthru.tests.tandoor-recipes-media

  :white_check_mark: 2 packages built:

- tandoor-recipes.passthru.tests.tandoor-recipes
- tandoor-recipes.passthru.tests.tandoor-recipes-script-name

---

Error logs: `x86_64-linux`

tandoor-recipes.passthru.tests.tandoor-recipes-media
<pre>machine # [   55.288395] gunicorn[1053]: [2026-04-20 03:47:49 +0000] [1053] [INFO] Listening at: http://127.0.0.1:8080 (1053)
machine # [   55.296189] gunicorn[1053]: [2026-04-20 03:47:49 +0000] [1053] [INFO] Using worker: sync
machine # [   55.311947] gunicorn[1065]: [2026-04-20 03:47:49 +0000] [1065] [INFO] Booting worker with pid: 1065
machine # Connection to localhost (127.0.0.1) 8080 port [tcp/http-alt] succeeded!
machine: (finished: waiting for TCP port 8080 on localhost, in 0.13 seconds)
machine: must succeed: curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;
machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0  0      0   0      0   0      0      0      0           00:01          0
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

---

Error logs: `aarch64-linux`

tandoor-recipes.passthru.tests.tandoor-recipes-media
<pre>machine # [   59.799399] gunicorn[1058]: [2026-04-20 03:47:57 +0000] [1058] [INFO] Listening at: http://127.0.0.1:8080 (1058)
machine # [   59.803585] gunicorn[1058]: [2026-04-20 03:47:57 +0000] [1058] [INFO] Using worker: sync
machine # [   59.806340] gunicorn[1070]: [2026-04-20 03:47:57 +0000] [1070] [INFO] Booting worker with pid: 1070
machine # Connection to localhost (127.0.0.1) 8080 port [tcp/http-alt] succeeded!
machine: (finished: waiting for TCP port 8080 on localhost, in 1.14 seconds)
machine: must succeed: curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;
machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0  0      0   0      0   0      0      0      0           00:01          0
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 19, in &lt;module&gt;
!!!     machine.succeed(f&quot;curl --head {db_path} | grep \&quot;HTTP/1.1 404 Not Found\&quot;&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/hfifhm8hriimr9s92wz5fqfnl25lh3aw-python3-3.13.12/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>
