From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/harmonia: fix for harmonia 3.1.0
Date: Thu, 07 May 2026 22:57:32 +0000
Message-ID: <515949.c4401780597@nixpkgs.nixlore.dev>
In-Reply-To: <515949@nixpkgs.nixlore.dev>
References: <515949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515949#issuecomment-4401780597
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.harmonia` was working but it fails with this commit.
```
vm-test-run-harmonia-x86_64-linux> harmonia # [   15.528162] systemd[1]: Started DHCP Client.
vm-test-run-harmonia-x86_64-linux> harmonia # [   15.531576] systemd[1]: Reached target Multi-User System.
vm-test-run-harmonia-x86_64-linux> harmonia # [   15.533367] systemd[1]: Startup finished in 860ms (kernel) + 3.875s (initrd) + 10.796s (userspace) = 15.532s.
vm-test-run-harmonia-x86_64-linux> !!! Traceback (most recent call last):
vm-test-run-harmonia-x86_64-linux> !!!   File "<string>", line 3, in <module>
vm-test-run-harmonia-x86_64-linux> !!!     harmonia.wait_for_unit("harmonia.service")
vm-test-run-harmonia-x86_64-linux> !!!
vm-test-run-harmonia-x86_64-linux> !!! RequestedAssertionFailed: unit "harmonia.service" is inactive and there are no pending jobs
vm-test-run-harmonia-x86_64-linux> cleanup
vm-test-run-harmonia-x86_64-linux> kill QemuMachine (pid 14)
vm-test-run-harmonia-x86_64-linux> client01 # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
vm-test-run-harmonia-x86_64-linux> kill QemuMachine (pid 15)
vm-test-run-harmonia-x86_64-linux> harmonia # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
vm-test-run-harmonia-x86_64-linux> (finished: cleanup, in 0.22 seconds)
```
