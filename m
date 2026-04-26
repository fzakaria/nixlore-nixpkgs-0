From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Sun, 26 Apr 2026 18:37:36 +0000
Message-ID: <487367.c4322718363@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-4322718363
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487367 --additional-package nixosTests.netbird`
Commit: `eb194d92aef261873d5f6e5dbb61debce3f5a2d7`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- nixosTests.netbird.server-management
- nixosTests.netbird.server-relay

  :white_check_mark: 2 tests built:

- nixosTests.netbird.client
- nixosTests.netbird.server-signal

---

Error logs: `x86_64-linux`

nixosTests.netbird.server-management
<pre>managementWithPostgres # [   10.242522] netbird-mgmt[1211]: Error: failed reading provided config file: /var/lib/netbird-mgmt/management.json: failed fetching OIDC configuration from endpoint https://idp.test/.well-known/openid-configuration Get &quot;https://idp.test/.well-known/openid-configuration&quot;: dial tcp: lookup idp.test: no such host
managementWithPostgres # [   10.247876] systemd[1]: netbird-management.service: Main process exited, code=exited, status=1/FAILURE
managementWithPostgres # [   10.250121] systemd[1]: netbird-management.service: Failed with result &#x27;exit-code&#x27;.
managementWithPostgres # [   10.255850] dhcpcd[1067]: eth0: soliciting a DHCP lease
managementWithPostgres # [   10.423773] NET: Registered PF_PACKET protocol family
managementWithPostgres # [   10.265374] dhcpcd[1067]: eth0: offered 10.0.2.15 from 10.0.2.2
managementWithPostgres # [   10.268677] dhcpcd[1067]: eth0: probing address 10.0.2.15/24
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
!!!     management.wait_for_unit(&quot;netbird-management.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;netbird-management.service&quot; reached state &quot;failed&quot;
cleanup
kill QemuMachine (pid 15)
management # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
kill QemuMachine (pid 17)
managementWithPostgres # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
kill QemuMachine (pid 16)
managementWithRelay # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.14 seconds)</pre>

nixosTests.netbird.server-relay
<pre>relay # [    8.712583] NET: Registered PF_PACKET protocol family
relay # [    8.554365] dhcpcd[1084]: eth0: offered 10.0.2.15 from 10.0.2.2
relay # [    8.557202] dhcpcd[1084]: eth0: probing address 10.0.2.15/24
relay: (finished: waiting for unit netbird-relay.service, in 9.61 seconds)
relay: waiting for TCP port 8443 on localhost
relay # Connection to localhost (::1) 8443 port [tcp/pcsync-https] succeeded!
relay: (finished: waiting for TCP port 8443 on localhost, in 0.04 seconds)
relay: must succeed: test -d /var/lib/netbird-relay
relay: (finished: must succeed: test -d /var/lib/netbird-relay, in 0.01 seconds)
relay: must succeed: iptables -L INPUT -n | grep -q 8443
relay: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 11, in &lt;module&gt;
!!!     relay.succeed(&quot;iptables -L INPUT -n | grep -q 8443&quot;)
!!!
!!! RequestedAssertionFailed: command `iptables -L INPUT -n | grep -q 8443` failed (exit code 1)
cleanup
kill QemuMachine (pid 13)
relay # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.05 seconds)</pre>
