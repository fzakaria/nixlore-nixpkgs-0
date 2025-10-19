From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.12.9 -> 1.12.10
Date: Sun, 19 Oct 2025 03:25:33 +0000
Message-ID: <452624.c3419177849@nixpkgs.nixlore.dev>
In-Reply-To: <452624@nixpkgs.nixlore.dev>
References: <452624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452624#issuecomment-3419177849
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an flaky one.  Works locally.

```
vm-test-run-sing-box> fakeip # [    3.686662] systemd[1]: Startup finished in 1.538s (kernel) + 2.147s (userspace) = 3.685s.
vm-test-run-sing-box> fakeip # [    3.782221] sing-box[710]: ERROR[0000] network: missing default interface
vm-test-run-sing-box> fakeip # [    3.877334] tun: Universal TUN/TAP device driver, 1.6
vm-test-run-sing-box> fakeip # [    3.800765] (udev-worker)[437]: Network interface NamePolicy= disabled on kernel command line.
vm-test-run-sing-box> fakeip # [    3.801932] sing-box[710]: TRACE[0000] inbound/tun[inbound:tun]: creating stack
vm-test-run-sing-box> fakeip # [    3.803077] sing-box[710]: INFO[0000] inbound/tun[inbound:tun]: started at tun0
vm-test-run-sing-box> fakeip # [    3.804632] sing-box[710]: INFO[0000] service/resolved[service:resolved]: tcp server started at 127.0.0.53:53
vm-test-run-sing-box> fakeip # [    3.806105] sing-box[710]: INFO[0000] service/resolved[service:resolved]: udp server started at 127.0.0.53:53
vm-test-run-sing-box> fakeip # [    3.834134] sing-box[710]: INFO[0000] sing-box started (0.55s)
vm-test-run-sing-box> fakeip # [    3.835208] sing-box[710]: INFO[0000] service/resolved[service:resolved]: (resolvectl) SetLinkDomains tun0 ~.
vm-test-run-sing-box> fakeip # [    3.843516] sing-box[710]: INFO[0000] service/resolved[service:resolved]: (resolvectl) SetLinkDefaultRoute tun0 yes
vm-test-run-sing-box> fakeip # [    3.851555] sing-box[710]: INFO[0000] service/resolved[service:resolved]: (resolvectl) SetLinkDNSEx tun0 172.16.0.2:0, [fd00::2]:0
vm-test-run-sing-box> wireguard # [   14.715187] sing-box[708]: DEBUG[0010] endpoint/wireguard[outbound:wireguard]: peer(Iujk…KswY) - receiving keepalive packet
vm-test-run-sing-box> fakeip: (finished: waiting for unit sing-box.service, in 5.00 seconds)
vm-test-run-sing-box> fakeip: waiting for unit sys-devices-virtual-net-tun0.device
vm-test-run-sing-box> fakeip: (finished: waiting for unit sys-devices-virtual-net-tun0.device, in 0.02 seconds)
vm-test-run-sing-box> fakeip: waiting for success: ip route get 1.1.1.1 | grep 'dev tun0'
vm-test-run-sing-box> fakeip: (finished: waiting for success: ip route get 1.1.1.1 | grep 'dev tun0', in 0.02 seconds)
vm-test-run-sing-box> fakeip: must succeed: dig +short A acme.test @acme.test | grep '^198.18.'
vm-test-run-sing-box> fakeip # [    4.655697] sing-box[710]: INFO[0000] [3891715368 0ms] inbound/tun[inbound:tun]: inbound packet connection from 172.16.0.1:51088
vm-test-run-sing-box> fakeip # [    4.656746] sing-box[710]: INFO[0000] [3891715368 0ms] inbound/tun[inbound:tun]: inbound packet connection to 1.1.1.1:53
vm-test-run-sing-box> fakeip # [    4.657664] sing-box[710]: DEBUG[0000] [3891715368 2ms] router: match[0] => sniff
vm-test-run-sing-box> fakeip # [    4.658798] sing-box[710]: DEBUG[0000] [3891715368 3ms] router: sniffed packet protocol: dns
vm-test-run-sing-box> fakeip # [    4.659601] sing-box[710]: DEBUG[0000] [3891715368 3ms] router: match[1] protocol=dns => hijack-dns
vm-test-run-sing-box> fakeip # [    4.660643] sing-box[710]: DEBUG[0000] [3891715368 5ms] dns: exchange acme.test. IN A
vm-test-run-sing-box> fakeip # [    4.661405] sing-box[710]: DEBUG[0000] [3891715368 5ms] dns: match[1] query_type=[A AAAA] => route(dns:fakeip)
vm-test-run-sing-box> fakeip # [    4.662230] sing-box[710]: DEBUG[0000] [3891715368 5ms] dns: exchanged acme.test NOERROR 600
vm-test-run-sing-box> fakeip # [    4.663117] sing-box[710]: INFO[0000] [3891715368 5ms] dns: exchanged A acme.test. 600 IN A 198.18.0.3
vm-test-run-sing-box> fakeip: (finished: must succeed: dig +short A acme.test @acme.test | grep '^198.18.', in 0.08 seconds)
vm-test-run-sing-box> (finished: subtest: fakeip, in 5.12 seconds)
vm-test-run-sing-box> (finished: run the VM test script, in 31.13 seconds)
vm-test-run-sing-box> test script finished in 31.26s
vm-test-run-sing-box> cleanup
vm-test-run-sing-box> kill machine (pid 198)
vm-test-run-sing-box> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
vm-test-run-sing-box> kill machine (pid 56)
vm-test-run-sing-box> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
vm-test-run-sing-box> kill machine (pid 9)
vm-test-run-sing-box> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
vm-test-run-sing-box> kill machine (pid 163)
vm-test-run-sing-box> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
vm-test-run-sing-box> kill machine (pid 93)
vm-test-run-sing-box> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
vm-test-run-sing-box> kill machine (pid 128)
vm-test-run-sing-box> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
vm-test-run-sing-box> kill vlan (pid 7)
vm-test-run-sing-box> (finished: cleanup, in 0.02 seconds)
```
