From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tandoor-recipes: 2.3.6 -> 2.5.3
Date: Mon, 09 Mar 2026 22:04:46 +0000
Message-ID: <497927.c4027201295@nixpkgs.nixlore.dev>
In-Reply-To: <497927@nixpkgs.nixlore.dev>
References: <497927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497927#issuecomment-4027201295
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497927 --additional-package nixosTests.tandoor-recipes-media --additional-package nixosTests.tandoor-recipes-script-name --additional-package nixosTests.tandoor-recipes`
Commit: `d9c8a1484edcdaa3479ca689545bac2c76059946`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.tandoor-recipes-media

  :white_check_mark: 2 tests built:

- nixosTests.tandoor-recipes
- nixosTests.tandoor-recipes-script-name

  :white_check_mark: 1 package built:

- tandoor-recipes

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.tandoor-recipes-media

  :white_check_mark: 2 tests built:

- nixosTests.tandoor-recipes
- nixosTests.tandoor-recipes-script-name

  :white_check_mark: 1 package built:

- tandoor-recipes

---

Error logs: `x86_64-linux`

nixosTests.tandoor-recipes-media
<pre>machine # [   36.686079] gunicorn[997]: [2026-03-09 22:01:31 +0000] [997] [INFO] Listening at: http://127.0.0.1:8080 (997)
machine # [   36.687972] gunicorn[997]: [2026-03-09 22:01:31 +0000] [997] [INFO] Using worker: sync
machine # [   36.690895] gunicorn[1009]: [2026-03-09 22:01:31 +0000] [1009] [INFO] Booting worker with pid: 1009
machine # Connection to localhost (127.0.0.1) 8080 port [tcp/http-alt] succeeded!
machine: (finished: waiting for TCP port 8080 on localhost, in 1.09 seconds)
machine: must succeed: curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;
machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0  0      0   0      0   0      0      0      0           00:01              0  0      0   0      0   0      0      0      0           00:02              0  0      0   0      0   0      0      0      0           00:03              0  0      0   0      0   0      0      0      0           00:04              0  0      0   0      0   0      0      0      0           00:05              0  0      0   0      0   0      0      0      0           00:06              0  0      0   0      0   0      0      0      0           00:07              0  0      0   0      0   0      0      0      0           00:08              0  0  1.67M   0      0   0      0      0      0           00:09              0  0  1.67M   0      0   0      0      0      0           00:09              0  0  1.67M   0      0   0      0      0      0           00:09              0  0  1.67M   0      0   0      0      0      0           00:09              0
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 19, in &lt;module&gt;
!!!     machine.succeed(f&quot;curl --head {db_path} | grep \&quot;HTTP/1.1 404 Not Found\&quot;&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)</pre>

---

Error logs: `aarch64-linux`

nixosTests.tandoor-recipes-media
<pre>machine # [   51.607361] gunicorn[1032]: [2026-03-09 22:04:13 +0000] [1032] [INFO] Listening at: http://127.0.0.1:8080 (1032)
machine # [   51.608218] gunicorn[1032]: [2026-03-09 22:04:13 +0000] [1032] [INFO] Using worker: sync
machine # [   51.610081] gunicorn[1044]: [2026-03-09 22:04:13 +0000] [1044] [INFO] Booting worker with pid: 1044
machine # Connection to localhost (127.0.0.1) 8080 port [tcp/http-alt] succeeded!
machine: (finished: waiting for TCP port 8080 on localhost, in 1.14 seconds)
machine: must succeed: curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;
machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0  0      0   0      0   0      0      0      0           00:01              0  0      0   0      0   0      0      0      0           00:02              0  0      0   0      0   0      0      0      0           00:03              0  0      0   0      0   0      0      0      0           00:04              0  0      0   0      0   0      0      0      0           00:05              0  0      0   0      0   0      0      0      0           00:06              0  0      0   0      0   0      0      0      0           00:07              0  0      0   0      0   0      0      0      0           00:08              0  0      0   0      0   0      0      0      0           00:09              0  0      0   0      0   0      0      0      0           00:10              0  0      0   0      0   0      0      0      0           00:11              0  0      0   0      0   0      0      0      0           00:12              0  0  1.67M   0      0   0      0      0      0           00:12              0  0  1.67M   0      0   0      0      0      0           00:12              0  0  1.67M   0      0   0      0      0      0           00:12              0
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 19, in &lt;module&gt;
!!!     machine.succeed(f&quot;curl --head {db_path} | grep \&quot;HTTP/1.1 404 Not Found\&quot;&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --head http://localhost:8080/media/db.sqlite3 | grep &quot;HTTP/1.1 404 Not Found&quot;` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/w9vd2kfzfkz90g7005hbqp01cz6pgg25-python3-3.13.12/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>
