From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lego: {4.35.2 -> 5.2.2, enable __structuredAttrs and add versionCheckHook }
Date: Mon, 08 Jun 2026 10:34:03 +0000
Message-ID: <529467.c4647981784@nixpkgs.nixlore.dev>
In-Reply-To: <529467@nixpkgs.nixlore.dev>
References: <529467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529467#issuecomment-4647981784
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529467 --package nixosTests.acme`
Commit: `0cb975595ccf47834506621e3db35fbf8ac62ca1`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- nixosTests.acme.caddy
- nixosTests.acme.dns01
- nixosTests.acme.http01-builtin
- nixosTests.acme.httpd
- nixosTests.acme.nginx
- nixosTests.acme.nginx-without-reload

---

Error logs: `x86_64-linux`

nixosTests.acme.caddy
<pre>  File &quot;/nix/store/9rf0fldjmlghg21817iqc4hhzw3k9lz2-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/9rf0fldjmlghg21817iqc4hhzw3k9lz2-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py&quot;, line 183, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/9rf0fldjmlghg21817iqc4hhzw3k9lz2-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 434, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/9rf0fldjmlghg21817iqc4hhzw3k9lz2-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 392, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 192, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 30, in wrapper
  File &quot;&lt;string&gt;&quot;, line 30, in wrapper
  File &quot;&lt;string&gt;&quot;, line 30, in wrapper
  [Previous line repeated 17 more times]
  File &quot;&lt;string&gt;&quot;, line 29, in wrapper
  File &quot;&lt;string&gt;&quot;, line 12, in handle_fail
AssertionError: (&#x27;cert.pem issuer mismatch. Expected pebble got CN=minica root ca 1fffd5\n&#x27;,)</pre>

nixosTests.acme.dns01
<pre>client # [   18.716554] systemd[1]: Failed to start Order (and renew) ACME certificate for example.test.
client # [   18.718951] systemd[1]: Startup finished in 965ms (kernel) + 5.873s (initrd) + 11.880s (userspace) = 18.718s.
client: output: degraded

!!! Test &quot;Boot and acquire a new cert&quot; failed with error: &quot;command `systemctl is-system-running --wait` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 187, in &lt;module&gt;
!!!     wait_for_running(client)
!!!   File &quot;&lt;string&gt;&quot;, line 45, in wait_for_running
!!!     node.succeed(&quot;systemctl is-system-running --wait&quot;)
!!!
!!! RequestedAssertionFailed: command `systemctl is-system-running --wait` failed (exit code 1)
cleanup
kill QemuMachine (pid 36)
acme # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 71)
client # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 14)
dnsserver # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.27 seconds)</pre>

nixosTests.acme.http01-builtin
<pre>builtin # [   22.259233] systemd[1]: acme-order-renew-builtin.example.test.service: Failed with result &#x27;exit-code&#x27;.
builtin # [   22.261327] systemd[1]: Failed to start Order (and renew) ACME certificate for builtin.example.test.
builtin # [   22.266792] systemd[1]: Reached target renew-triggered.target.
builtin # [   22.268616] systemd[1]: Startup finished in 1.182s (kernel) + 6.810s (initrd) + 14.275s (userspace) = 22.268s.
builtin: output: degraded

!!! Test &quot;Boot and acquire a new cert&quot; failed with error: &quot;command `systemctl is-system-running --wait` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 188, in &lt;module&gt;
!!!     wait_for_running(builtin)
!!!   File &quot;&lt;string&gt;&quot;, line 45, in wait_for_running
!!!     node.succeed(&quot;systemctl is-system-running --wait&quot;)
!!!
!!! RequestedAssertionFailed: command `systemctl is-system-running --wait` failed (exit code 1)
cleanup
kill QemuMachine (pid 14)
acme # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 44)
builtin # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.17 seconds)</pre>

nixosTests.acme.httpd
<pre>webserver # [   36.874137] acme-order-renew-proxied.example.test-start[1711]: + exit 10
webserver # [   36.875905] systemd[1]: acme-order-renew-proxied.example.test.service: Main process exited, code=exited, status=10/n/a
webserver # [   36.882610] systemd[1]: acme-order-renew-proxied.example.test.service: Failed with result &#x27;exit-code&#x27;.
webserver # [   36.887464] systemd[1]: Failed to start Order (and renew) ACME certificate for proxied.example.test.
webserver # Job for acme-order-renew-proxied.example.test.service failed because the control process exited with error code.
webserver # See &quot;systemctl status acme-order-renew-proxied.example.test.service&quot; and &quot;journalctl -xeu acme-order-renew-proxied.example.test.service&quot; for details.
webserver: output:
!!! Test &quot;Acquire a cert through a proxied lego&quot; failed with error: &quot;command `systemctl start acme-order-renew-proxied.example.test.service` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 192, in &lt;module&gt;
!!!     webserver.succeed(f&quot;systemctl start acme-order-renew-{fqdn}.service&quot;)
!!!
!!! RequestedAssertionFailed: command `systemctl start acme-order-renew-proxied.example.test.service` failed (exit code 1)
cleanup
kill QemuMachine (pid 43)
webserver # [   36.913647] systemd[1]: Starting httpd-config-reload.service...
acme # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 14)
webserver # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.19 seconds)</pre>

nixosTests.acme.nginx
<pre>webserver # [   36.928200] acme-order-renew-proxied.example.test-start[1321]: Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Self-signed certs are in place and dependant services will still start.
webserver # [   36.932285] acme-order-renew-proxied.example.test-start[1321]: + exit 10
webserver # [   36.934834] systemd[1]: acme-order-renew-proxied.example.test.service: Main process exited, code=exited, status=10/n/a
webserver # [   36.937155] systemd[1]: acme-order-renew-proxied.example.test.service: Failed with result &#x27;exit-code&#x27;.
webserver # [   36.940770] systemd[1]: Failed to start Order (and renew) ACME certificate for proxied.example.test.
webserver # Job for acme-order-renew-proxied.example.test.service failed because the control process exited with error code.
webserver # See &quot;systemctl status acme-order-renew-proxied.example.test.service&quot; and &quot;journalctl -xeu acme-order-renew-proxied.example.test.service&quot; for details.
webserver: output:
!!! Test &quot;Acquire a cert through a proxied lego&quot; failed with error: &quot;command `systemctl start acme-order-renew-proxied.example.test.service` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 192, in &lt;module&gt;
!!!     webserver.succeed(f&quot;systemctl start acme-order-renew-{fqdn}.service&quot;)
!!!
!!! RequestedAssertionFailed: command `systemctl start acme-order-renew-proxied.example.test.service` failed (exit code 1)
cleanup
kill QemuMachine (pid 42)
acme # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 14)
webserver # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.19 seconds)</pre>

nixosTests.acme.nginx-without-reload
<pre>webserver # [   38.167273] acme-order-renew-proxied.example.test-start[1374]: Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Self-signed certs are in place and dependant services will still start.
webserver # [   38.170320] acme-order-renew-proxied.example.test-start[1374]: + exit 10
webserver # [   38.171871] systemd[1]: acme-order-renew-proxied.example.test.service: Main process exited, code=exited, status=10/n/a
webserver # [   38.174976] systemd[1]: acme-order-renew-proxied.example.test.service: Failed with result &#x27;exit-code&#x27;.
webserver # [   38.178233] systemd[1]: Failed to start Order (and renew) ACME certificate for proxied.example.test.
webserver # Job for acme-order-renew-proxied.example.test.service failed because the control process exited with error code.
webserver # See &quot;systemctl status acme-order-renew-proxied.example.test.service&quot; and &quot;journalctl -xeu acme-order-renew-proxied.example.test.service&quot; for details.
webserver: output:
!!! Test &quot;Acquire a cert through a proxied lego&quot; failed with error: &quot;command `systemctl start acme-order-renew-proxied.example.test.service` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 192, in &lt;module&gt;
!!!     webserver.succeed(f&quot;systemctl start acme-order-renew-{fqdn}.service&quot;)
!!!
!!! RequestedAssertionFailed: command `systemctl start acme-order-renew-proxied.example.test.service` failed (exit code 1)
cleanup
kill QemuMachine (pid 57)
acme # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 14)
webserver # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.20 seconds)</pre>
