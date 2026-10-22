From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Thu, 22 Oct 2026 13:28:50 +0000
Message-ID: <567242.c6341959963@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6341959963
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`6c202a38947d8f6bf5f54b06770a18fc69a7cd2f`](https://github.com/NixOS/nixpkgs/commit/6c202a38947d8f6bf5f54b06770a18fc69a7cd2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c202a38947d8f6bf5f54b06770a18fc69a7cd2f..pull/567242/head))
Merge: [`4c5f58afa4b4c23b760298e09da9b98003b6ffdb`](https://github.com/NixOS/nixpkgs/commit/4c5f58afa4b4c23b760298e09da9b98003b6ffdb)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/39782160522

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
<pre>controller # [  187.183000] paperclip-deployment[954]: {&quot;level&quot;:30,&quot;time&quot;:1792675472860,&quot;pid&quot;:954,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:116,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/f2f0222c-89dd-4e93-975a-f3ca06bed451&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:34726},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;3017&quot;,&quot;etag&quot;:&quot;W/\&quot;bc9-Zhy/EAsbPsOK7qv6tXhqWu0xQGE\&quot;&quot;}},&quot;responseTime&quot;:17,&quot;msg&quot;:&quot;GET /heartbeat-runs/f2f0222c-89dd-4e93-975a-f3ca06bed451 200&quot;}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 43, in &lt;module&gt;
!!!     invoke()
!!!   File &quot;&lt;string&gt;&quot;, line 40, in invoke
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{run_id} | jq -e &#x27;.status == \&quot;succeeded\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.21 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 85)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
controller # [2026-10-22T13:24:33Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-22T13:24:33Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-22T13:24:33Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
worker # [2026-10-22T13:24:33Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-22T13:24:33Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-22T13:24:33Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.54 seconds)</pre>
