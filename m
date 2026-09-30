From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Wed, 30 Sep 2026 16:09:49 +0000
Message-ID: <567242.c5915094100@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5915094100
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`8465d62d2f9c7e3381ed6e5e69032d382ce9cb67`](https://github.com/NixOS/nixpkgs/commit/8465d62d2f9c7e3381ed6e5e69032d382ce9cb67) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8465d62d2f9c7e3381ed6e5e69032d382ce9cb67..pull/567242/head))
Merge: [`4cdd51c4f601893ed2c3c2b225508ee2b0464ea2`](https://github.com/NixOS/nixpkgs/commit/4cdd51c4f601893ed2c3c2b225508ee2b0464ea2)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36738582836

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/l13m8dq1229dsznkv35m1vl2fnyc8k6x-paperclip-0.3.1-unstable-2026-09-30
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
<pre>controller # [  118.065169] paperclip-deployment[1696]: {&quot;level&quot;:30,&quot;time&quot;:1790784409573,&quot;pid&quot;:1696,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:7,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/51c9626d-dcf1-4370-b061-7f9b209f6e61&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:60032},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;3400&quot;,&quot;etag&quot;:&quot;W/\&quot;d48-PJH7yl+392aBIKN21AKziL09Nks\&quot;&quot;}},&quot;responseTime&quot;:50,&quot;msg&quot;:&quot;GET /heartbeat-runs/51c9626d-dcf1-4370-b061-7f9b209f6e61 200&quot;}
controller: output: false

!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 68, in &lt;module&gt;
!!!     controller.succeed(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{successor_id} | jq -e &#x27;.status == \&quot;queued\&quot;&#x27;&quot;)
!!!
!!! RequestedAssertionFailed: command `curl -fsS -b /run/board-cookies http://localhost:3115/api/heartbeat-runs/51c9626d-dcf1-4370-b061-7f9b209f6e61 | jq -e &#x27;.status == &quot;queued&quot;&#x27;` failed (exit code 1)
cleanup
kill QemuMachine (pid 87)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-09-30T16:06:50Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T16:06:50Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T16:06:50Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-09-30T16:06:50Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T16:06:50Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T16:06:50Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.51 seconds)</pre>
