From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.568.2 -> 2.568.3
Date: Wed, 02 Sep 2026 16:28:17 +0000
Message-ID: <559184.r5092297159@nixpkgs.nixlore.dev>
In-Reply-To: <559184@nixpkgs.nixlore.dev>
References: <559184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559184#pullrequestreview-5092297159
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, the test failure seems to be related to my env.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559184 --additional-package jenkins.tests`
Commit: `6f44084ada20aea1fbe5392a59e23343836d0216`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- jenkins.tests.jenkins

  :white_check_mark: 2 packages built:

- jenkins
- jenkins.tests.jenkins-cli

---

jenkins.tests.jenkins
<pre>master # [   19.346732] jenkins-start[709]: 	at java.base/java.lang.Thread.run(Thread.java:1474)
master # [   19.346747] jenkins-start[709]: Caused: java.util.concurrent.ExecutionException
master # [   19.346763] jenkins-start[709]: 	at java.base/java.util.concurrent.FutureTask.report(FutureTask.java:124)
master # [   19.346778] jenkins-start[709]: 	at java.base/java.util.concurrent.FutureTask.get(FutureTask.java:207)
master # [   19.346792] jenkins-start[709]: 	at hudson.remoting.LocalChannel$FutureImpl.get(LocalChannel.java:95)
master # [   19.346806] jenkins-start[709]: 	at hudson.node_monitors.AbstractAsyncNodeMonitorDescriptor.monitorDetailed(AbstractAsyncNodeMonitorDescriptor.java:112)
master # [   19.346821] jenkins-start[709]: 	at hudson.node_monitors.AbstractAsyncNodeMonitorDescriptor.monitor(AbstractAsyncNodeMonitorDescriptor.java:76)
master # [   19.346835] jenkins-start[709]: 	at hudson.node_monitors.AbstractNodeMonitorDescriptor$Record.run(AbstractNodeMonitorDescriptor.java:324)
!!! Test &quot;jobs are declarative&quot; failed with error: &quot;action timed out after 901.06 seconds (timeout=900.0)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 18, in &lt;module&gt;
!!!     master.wait_until_succeeds(&quot;test -f /var/lib/jenkins/jobs/job-1/config.xml&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 901.06 seconds (timeout=900.0)
cleanup
kill QemuMachine (pid 50)
master # qemu-system-aarch64: terminating on signal 15 from pid 41 (/nix/store/lfh101cfjj8p8npcari9hk0lbqi33yvh-python3-3.14.7/bin/python3.14)
kill QemuMachine (pid 49)
slave # qemu-system-aarch64: terminating on signal 15 from pid 41 (/nix/store/lfh101cfjj8p8npcari9hk0lbqi33yvh-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.19 seconds)</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
