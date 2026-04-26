From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifi: 10.1.89 -> 10.2.105
Date: Sun, 26 Apr 2026 23:50:34 +0000
Message-ID: <511607.c4323337405@nixpkgs.nixlore.dev>
In-Reply-To: <511607@nixpkgs.nixlore.dev>
References: <511607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511607#issuecomment-4323337405
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511607 --additional-package nixosTests.unifi`
Commit: `5192eb03bad6282dc2ba4b5e3e9950f8e6e6bb3f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.unifi

  :white_check_mark: 1 package built:

- unifi

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.unifi

  :white_check_mark: 1 package built:

- unifi

---

Error logs: `x86_64-linux`

nixosTests.unifi
<pre>machine # [   62.033543] systemd[1]: unifi.service: Scheduled restart job, restart counter is at 6.
machine # [   62.074488] systemd[1]: Starting UniFi controller daemon...
machine # [   62.816156] java[1417]: Error: LinkageError occurred while loading main class com.ubnt.ace.Launcher
machine # [   62.818480] java[1417]: 	java.lang.UnsupportedClassVersionError: com/ubnt/ace/Launcher has been compiled by a more recent version of the Java Runtime (class file version 69.0), this version of the Java Runtime only recognizes class file versions up to 61.0
machine # [   62.943864] systemd[1]: unifi.service: Main process exited, code=exited, status=1/FAILURE
machine # [   62.946446] systemd[1]: unifi.service: Failed with result &#x27;exit-code&#x27;.
machine # [   62.953843] systemd[1]: Failed to start UniFi controller daemon.
machine # [   63.287367] systemd[1]: unifi.service: Scheduled restart job, restart counter is at 7.
machine # [   63.289482] systemd[1]: unifi.service: Start request repeated too quickly.
machine # [   63.291832] systemd[1]: unifi.service: Failed with result &#x27;start-limit-hit&#x27;.
machine # [   63.295137] systemd[1]: Failed to start UniFi controller daemon.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.wait_for_unit(&quot;unifi.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;unifi.service&quot; reached state &quot;failed&quot;
cleanup
kill QemuMachine (pid 13)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.50 seconds)</pre>

---

Error logs: `aarch64-linux`

nixosTests.unifi
<pre>machine # [   14.113278] systemd[1]: unifi.service: Scheduled restart job, restart counter is at 4.
machine # [   14.121826] systemd[1]: Starting UniFi controller daemon...
machine # [   14.351920] java[1277]: Error: LinkageError occurred while loading main class com.ubnt.ace.Launcher
machine # [   14.353184] java[1277]:    java.lang.UnsupportedClassVersionError: com/ubnt/ace/Launcher has been compiled by a more recent version of the Java Runtime (class file version 69.0), this version of the Java Runtime only recognizes class file versions up to 61.0
machine # [   14.360885] systemd[1]: unifi.service: Main process exited, code=exited, status=1/FAILURE
machine # [   14.362423] systemd[1]: unifi.service: Failed with result &#x27;exit-code&#x27;.
machine # [   14.363192] systemd[1]: Failed to start UniFi controller daemon.
machine # [   14.679217] systemd[1]: unifi.service: Scheduled restart job, restart counter is at 5.
machine # [   14.684316] systemd[1]: unifi.service: Start request repeated too quickly.
machine # [   14.686308] systemd[1]: unifi.service: Failed with result &#x27;start-limit-hit&#x27;.
machine # [   14.692241] systemd[1]: Failed to start UniFi controller daemon.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.wait_for_unit(&quot;unifi.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;unifi.service&quot; reached state &quot;failed&quot;
cleanup
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.16 seconds)</pre>
