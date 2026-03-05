From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_clickhouse:_26.1.3.52-stable_=E2=86=92_26.2.3.2?= =?utf-8?q?-stable,_clickhouse-lts:_25.8.15.35-lts_=E2=86=92_25.8.18.1-lts?=
Date: Thu, 05 Mar 2026 06:11:22 +0000
Message-ID: <496435.c4002497010@nixpkgs.nixlore.dev>
In-Reply-To: <496435@nixpkgs.nixlore.dev>
References: <496435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496435#issuecomment-4002497010
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixosTests.clickhouse.ui` is broken:
```
browser # [   13.220836] systemd[1]: Startup finished in 2.868s (kernel) + 10.347s (userspace) = 13.215s.
browser: waiting for unit network-online.target
browser: (finished: waiting for unit network-online.target, in 0.07 seconds)
browser: must succeed: curl -kLs http://clickhouse:8123/play | grep 'ClickHouse Query'
browser: (finished: must succeed: curl -kLs http://clickhouse:8123/play | grep 'ClickHouse Query', in 0.06 seconds)
browser: must succeed: PYTHONUNBUFFERED=1 clickhouse-selenium-script
browser # [   15.696160] dbus-daemon[633]: [system] Activating via systemd: service name='org.freedesktop.timedate1' unit='dbus-org.freedesktop.timedate1.service' requested by ':1.4' (uid=0 pid=893 comm="/run/curre
nt-system/sw/bin/firefox --marionette --")
browser # [   15.710785] systemd[1]: Starting Time & Date Service...
browser # [   15.809729] systemd[1]: Started Time & Date Service.
browser # [   15.812463] dbus-daemon[633]: [system] Successfully activated service 'org.freedesktop.timedate1'
clickhouse # [   32.249912] clickhouse-server[804]: 2026.03.05 06:10:03.412381 [ 829 ] {} <Warning> HTTPServerRequest: Got an HTTP request with no content length and no chunked/multipart encoding, it may be impossi
ble to distinguish graceful EOF from abnormal connection loss
browser # Traceback (most recent call last):
browser #   File "/run/current-system/sw/bin/clickhouse-selenium-script", line 37, in <module>
browser #     assert len(driver.find_elements(
browser #            ^^^^^^^^^^^^^^^^^^^^^^^^^
browser #       By.XPATH, "//div[@id='check-mark']")) == 1
browser #       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
browser # AssertionError
browser: output:
!!! Traceback (most recent call last):
!!!   File "<string>", line 11, in <module>
!!!     browser.succeed("PYTHONUNBUFFERED=1 clickhouse-selenium-script")
!!!
!!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 clickhouse-selenium-script` failed (exit code 1)
cleanup
kill machine (pid 43)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)
```
