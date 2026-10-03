From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.568.3 -> 2.580.1
Date: Sat, 03 Oct 2026 12:20:26 +0000
Message-ID: <568771.r5400716230@nixpkgs.nixlore.dev>
In-Reply-To: <568771@nixpkgs.nixlore.dev>
References: <568771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568771#pullrequestreview-5400716230
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah Jenkins itself looks fine, I think we can merge and deal with whatever the issue is in a distinct PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568771 --tests`
Commit: `cdc2a3bb95eaa411b26587ea29facb7eec5754dd`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- jenkins.tests.jenkins

  ✅ 1 test built:

- jenkins.tests.jenkins-cli

  ✅ 1 package built:

- jenkins

---

jenkins.tests.jenkins
<pre>master # [  920.659144] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
master # [  920.661227] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Test &quot;jobs are declarative&quot; failed with error: &quot;action timed out after 900.91 seconds (timeout=900.0)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 18, in &lt;module&gt;
!!!     master.wait_until_succeeds(&quot;test -f /var/lib/jenkins/jobs/job-1/config.xml&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.91 seconds (timeout=900.0)
cleanup
kill QemuMachine (pid 47)
master # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
master # [2026-10-03T12:14:15Z INFO  virtiofsd] Client disconnected, shutting down
master # [2026-10-03T12:14:15Z INFO  virtiofsd] Client disconnected, shutting down
master # [2026-10-03T12:14:15Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 48)
slave # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
slave # [2026-10-03T12:14:15Z INFO  virtiofsd] Client disconnected, shutting down
slave # [2026-10-03T12:14:15Z INFO  virtiofsd] Client disconnected, shutting down
slave # [2026-10-03T12:14:15Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.26 seconds)</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
