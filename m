From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: 6.20.0 -> 6.21.0, incus-lts: 6.0.5 -> 6.0.5-unstable-2026-01-23
Date: Fri, 23 Jan 2026 22:58:18 +0000
Message-ID: <483095.c3792938721@nixpkgs.nixlore.dev>
In-Reply-To: <483095@nixpkgs.nixlore.dev>
References: <483095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483095#issuecomment-3792938721
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483095 --additional-package incus.tests`
Commit: `7e1f8056e5b281d5e8b361b369065dfd9ad7a8ba`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- incus.tests

  :white_check_mark: 3 packages built:

- incus
- incus.agent_loader
- incus.doc

---

Error logs: `x86_64-linux`

incus.tests
<pre>server: (finished: must succeed: su - testuser bash -c &#x27;incus list&#x27;, in 2.27 seconds)
server: must succeed: incus project show user-1000
server: (finished: must succeed: incus project show user-1000, in 0.03 seconds)
server: must fail: su - testuser bash -c &#x27;incus storage list&#x27;
server # [   39.988520] su[2041]: Successful su for testuser by root
server # [   39.999449] su[2041]: pam_unix(su:session): session opened for user testuser(uid=1000) by (uid=0)
server # [   40.048500] su[2041]: pam_unix(su:session): session closed for user testuser
!!! Test &quot;incus-user allows restricted access for users&quot; failed with error: &quot;command `su - testuser bash -c &#x27;incus storage list&#x27;` unexpectedly succeeded&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 147, in &lt;module&gt;
!!!     server.fail(&quot;su - testuser bash -c &#x27;incus storage list&#x27;&quot;)
!!!
!!! RequestedAssertionFailed: command `su - testuser bash -c &#x27;incus storage list&#x27;` unexpectedly succeeded
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
kill vlan (pid 7)
vde_switch: EOF data port: Interrupted system call
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.03 seconds)</pre>
