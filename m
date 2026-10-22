From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Thu, 22 Oct 2026 15:11:25 +0000
Message-ID: <567242.c6344163773@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6344163773
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`024e497e227c49f0712a1d6b6cb434979df60d73`](https://github.com/NixOS/nixpkgs/commit/024e497e227c49f0712a1d6b6cb434979df60d73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/024e497e227c49f0712a1d6b6cb434979df60d73..pull/567242/head))
Merge: [`fafb886fb23016bee8ed09addb6123b4e4de7e34`](https://github.com/NixOS/nixpkgs/commit/fafb886fb23016bee8ed09addb6123b4e4de7e34)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/39798859551

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/9q89xsbvyrzwxs2gybhv3w9cabxphiqh-paperclip-0.3.1-unstable-2026-10-22
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip

---

Error logs: `x86_64-linux`

nixosTests.paperclip
<pre>controller # [  133.564658] paperclip-deployment[2395]: {&quot;level&quot;:30,&quot;time&quot;:1792681850532,&quot;pid&quot;:2395,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:8,&quot;method&quot;:&quot;POST&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/d4e81397-2a08-4cac-a335-125c879043a7/cancel&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;,&quot;content-type&quot;:&quot;application/json&quot;,&quot;origin&quot;:&quot;http://localhost:3115&quot;,&quot;content-length&quot;:&quot;2&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:55372},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8264&quot;,&quot;etag&quot;:&quot;W/\&quot;2048-vSXv6Y0jKx1LUcHyt67p7vRbDvs\&quot;&quot;}},&quot;responseTime&quot;:60,&quot;msg&quot;:&quot;POST /heartbeat-runs/d4e81397-2a08-4cac-a335-125c879043a7/cancel 200&quot;}
controller: output: false

!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 157, in &lt;module&gt;
!!!     controller.succeed(f&quot;curl -fsS -b /run/board-cookies -H &#x27;Content-Type: application/json&#x27; -H &#x27;Origin: {board_url}&#x27; --data &#x27;{{}}&#x27; {board_url}/api/heartbeat-runs/{crash_id}/cancel | jq -e &#x27;.status == \&quot;cancelled\&quot; and .resultJson.executionCancellation.state == \&quot;acknowledged\&quot;&#x27;&quot;)
!!!
!!! RequestedAssertionFailed: command `curl -fsS -b /run/board-cookies -H &#x27;Content-Type: application/json&#x27; -H &#x27;Origin: http://localhost:3115&#x27; --data &#x27;{}&#x27; http://localhost:3115/api/heartbeat-runs/d4e81397-2a08-4cac-a335-125c879043a7/cancel | jq -e &#x27;.status == &quot;cancelled&quot; and .resultJson.executionCancellation.state == &quot;acknowledged&quot;&#x27;` failed (exit code 1)
cleanup
kill QemuMachine (pid 81)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
controller # [2026-10-22T15:10:50Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-22T15:10:50Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-22T15:10:50Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
worker # [2026-10-22T15:10:51Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-22T15:10:51Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-22T15:10:51Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.67 seconds)</pre>
