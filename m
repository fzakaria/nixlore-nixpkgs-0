From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sat, 26 Sep 2026 22:10:48 +0000
Message-ID: <567242.c5850341272@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5850341272
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --eval github --additional-package nixosTests.paperclip`
Commit: [`7004727314dc28ab02ca705dba41974fe2281f36`](https://github.com/NixOS/nixpkgs/commit/7004727314dc28ab02ca705dba41974fe2281f36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7004727314dc28ab02ca705dba41974fe2281f36..pull/567242/head))
Merge: [`b89e8bddf4783637066320b914c73734be8f3f90`](https://github.com/NixOS/nixpkgs/commit/b89e8bddf4783637066320b914c73734be8f3f90)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36274064093

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/fz9wvzz4fvrb1wackld7wlp7wzk0j7pj-paperclip-0.3.1-unstable-2026-09-26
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
<pre>controller # curl: [   55.130217] paperclip-deployment[940]: {&quot;level&quot;:40,&quot;time&quot;:1790460489186,&quot;pid&quot;:940,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:4,&quot;method&quot;:&quot;POST&quot;,&quot;url&quot;:&quot;/api/agents/06eefd1b-dd24-4830-918b-7a1ac92f10d0/keys&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;controller:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;content-type&quot;:&quot;application/json&quot;,&quot;origin&quot;:&quot;http://controller:3115&quot;,&quot;content-length&quot;:&quot;19&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:38108},&quot;reqBody&quot;:{&quot;name&quot;:&quot;callback&quot;,&quot;scope&quot;:{&quot;kind&quot;:&quot;standard&quot;}},&quot;routePath&quot;:&quot;/agents/:id/keys&quot;,&quot;res&quot;:{&quot;statusCode&quot;:403,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;33&quot;,&quot;etag&quot;:&quot;W/\&quot;21-2BbZTgr/jSqW+i+Vk9ydSEnmDSw\&quot;&quot;}},&quot;responseTime&quot;:8,&quot;msg&quot;:&quot;POST /api/agents/06eefd1b-dd24-4830-918b-7a1ac92f10d0/keys 403&quot;}
controller # (22) The requested URL returned error: 403
controller: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
!!!     controller.succeed(f&quot;curl -fsS -b /run/board-cookies -H &#x27;Content-Type: application/json&#x27; -H &#x27;Origin: http://controller:3115&#x27; --data &#x27;{{\&quot;name\&quot;:\&quot;callback\&quot;}}&#x27; http://controller:3115/api/agents/{agent_id}/keys &gt; /run/callback-key.json&quot;)
!!!
!!! RequestedAssertionFailed: command `curl -fsS -b /run/board-cookies -H &#x27;Content-Type: application/json&#x27; -H &#x27;Origin: http://controller:3115&#x27; --data &#x27;{&quot;name&quot;:&quot;callback&quot;}&#x27; http://controller:3115/api/agents/06eefd1b-dd24-4830-918b-7a1ac92f10d0/keys &gt; /run/callback-key.json` failed (exit code 22)
cleanup
kill QemuMachine (pid 82)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
controller # [2026-09-26T22:08:09Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-26T22:08:09Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-26T22:08:09Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
worker # [2026-09-26T22:08:10Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-26T22:08:10Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-26T22:08:10Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.48 seconds)</pre>
