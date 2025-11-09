From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Sun, 09 Nov 2025 23:32:14 +0000
Message-ID: <453185.c3508945570@nixpkgs.nixlore.dev>
In-Reply-To: <453185@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#issuecomment-3508945570
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453185 --additional-package immich.passthru.tests`
Commit: `f3ed29164a473ea62361abbc014246f8ad2c0a12`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- immich.passthru.tests.immich-vectorchord-reindex

  :white_check_mark: 2 packages built:

- immich.passthru.tests.immich
- immich.passthru.tests.immich-vectorchord-migration

---

Error logs: `x86_64-linux`

immich.passthru.tests.immich-vectorchord-reindex
<pre>machine # [  932.418665] psql[1929]: ALTER EXTENSION
machine # [  932.424847] psql[1929]: psql:/nix/store/by7nqhfhzwzm5bqp81rakbgcgbspzpvh-immich-pgvectors-setup.sql:15: NOTICE:  version &quot;0.5.2&quot; of extension &quot;vchord&quot; is already installed
machine # [  932.439765] psql[1929]: ALTER EXTENSION
machine # [  932.526784] psql[1929]: ALTER SCHEMA
machine # [  935.705299] systemd[1]: Finished PostgreSQL Setup Scripts.
machine # [  935.955935] systemd[1]: Reached target PostgreSQL.
machine # [  936.072460] systemd[1]: Reached target Multi-User System.
machine # [  936.121665] systemd[1]: Startup finished in 4min 21.513s (kernel) + 11min 14.522s (userspace) = 15min 36.036s.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     immich_works()
!!!   File &quot;&lt;string&gt;&quot;, line 2, in immich_works
!!!     machine.wait_for_unit(&quot;immich-server.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;immich-server.service&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.07 seconds)</pre>
