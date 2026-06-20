From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Sat, 20 Jun 2026 05:14:57 +0000
Message-ID: <533428.c4756567385@nixpkgs.nixlore.dev>
In-Reply-To: <533428@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#issuecomment-4756567385
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built all the apparmor, audit, and bpf users in nixos/tests: they all pass with this change _except_ for one regression to `nixosTests.incus` with an audit line containing `apparmor="DENIED"`:
```
$ nix-build -A nixosTests.incus
...
error: builder for '/nix/store/a5r6sl5wp1xb217ymag966lfs0jh28y8-vm-test-run-incus-7.1.0-all.drv' failed with exit code 1;
       last 30 log lines:
       > server # [  173.315273] dhcpcd[4063]: veth4b3f19a5: soliciting a DHCP lease
       > server # [  173.326344] dhcpcd[4063]: veth4b3f19a5: offered 10.0.10.45 from 10.0.10.1
       > server # [  173.335936] dhcpcd[4063]: veth4b3f19a5: ignoring offer of 10.0.10.45 from 10.0.10.1
       > server # [  173.346817] dhcpcd[4063]: veth4b3f19a5: carrier lost
       > server # [  173.772752] physeaWWpW: renamed from veth4b3f19a5
       > server # [  173.783285] incusbr0: port 1(veth9995b19c) entered disabled state
       > server # [  173.789677] eth0: renamed from physeaWWpW
       > server # [  173.798635] incusbr0: port 1(veth9995b19c) entered blocking state
       > server # [  173.802379] incusbr0: port 1(veth9995b19c) entered forwarding state
       > server # [  173.738664] dhcpcd[4063]: veth4b3f19a5: deleting address fe80::1266:6aff:febe:9415
       > server # [  174.118723] dhcpcd[4063]: veth4b3f19a5: removing interface
       > server # [  174.544530] audit: type=1400 audit(1781930957.970:29): apparmor="DENIED" operation="change_profile" class="file" info="label not found" error=-2 profile="incusd" name=696E637573642028756E636F6E66696E656429 pid=4161 comm="incusd"
       > server # [  174.187052] dhcpcd[4063]: veth9995b19c: carrier lost
       > server # [  174.213396] incusd[3857]: time="2026-06-20T04:49:18Z" level=error msg="Failed starting instance" action=start created="2026-06-20 04:47:54.840294358 +0000 UTC" ephemeral=false instance=alive-warthog instanceType=container project=default stateful=false used="2026-06-20 04:48:54.747045628 +0000 UTC"
       > server # Error: Failed to run: /nix/store/dihyxbj3wkkkww4a5qxc96gjq3ici7zy-incus-7.1.0/bin/incusd forkstart alive-warthog /var/lib/incus/containers /run/incus/alive-warthog/lxc.conf /var/log/incus/alive-warthog: exit status 1
       > server # Try `incus info --show-log alive-warthog` for more info
       > server # [  174.233454] incusd[3857]: time="2026-06-20T04:49:18Z" level=warning msg="Failed closing connection" err="close unix /var/lib/incus/unix.socket->@: use of closed network connection"
       > server: output:
       > !!! Test "[container/c1] CPU limits can be managed" failed with error: "command `incus start alive-warthog` failed (exit code 1)"
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 178, in <module>
       > !!!     server.set_instance_config(instance_name, "limits.cpu=1", restart=True)
       > !!!   File "<string>", line 62, in set_instance_config
       > !!!     super().succeed(f"incus start {name}")
       > !!!
       > !!! RequestedAssertionFailed: command `incus start alive-warthog` failed (exit code 1)
       > cleanup
       > kill QemuMachine (pid 14)
       > server # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
       > (finished: cleanup, in 1.02 seconds)
```
