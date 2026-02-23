From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Containerd: fix go124 symlink resolution
Date: Mon, 23 Feb 2026 17:02:13 +0000
Message-ID: <482748.c3946033043@nixpkgs.nixlore.dev>
In-Reply-To: <482748@nixpkgs.nixlore.dev>
References: <482748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482748#issuecomment-3946033043
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo @offlinehacker @vdemeester Added new patch that solve /etc/group absolute symlink problem in container ver. 2.2.1 - https://github.com/containerd/containerd/pull/12925.

Also updated test to include /etc/group.

We are stuck to containerd ver. 2.1.5 because of these bugs.

Test without patch:
``` 
machine: must succeed: /nix/store/dhl49y9c1bgxi5xzb1107b8m2zrp46sc-containerd-2.2.1/bin/ctr run --rm --net-host --snapshotter native docker.io/library/nixos-symlink-passwd-test:latest container1
machine # [   21.099805] systemd[1]: var-lib-containerd-tmpmounts-containerd\x2dmount1304644478.mount: Deactivated successfully.
machine # [   21.123694] systemd[1]: var-lib-containerd-tmpmounts-containerd\x2dmount179602876.mount: Deactivated successfully.
machine # ctr: mount callback failed on /tmp/containerd-mount3604889490: openat etc/group: path escapes from parent
machine: output:
!!! Traceback (most recent call last):
!!!   File "<string>", line 17, in <module>
!!!     out = machine.succeed("/nix/store/dhl49y9c1bgxi5xzb1107b8m2zrp46sc-containerd-2.2.1/bin/ctr run --rm --net-host --snapshotter native " + ref + " container1")
!!!
!!! RequestedAssertionFailed: command `/nix/store/dhl49y9c1bgxi5xzb1107b8m2zrp46sc-containerd-2.2.1/bin/ctr run --rm --net-host --snapshotter native docker.io/library/nixos-symlink-passwd-test:latest container1` failed (exit code 1)
An exception has occurred, use %tb to see the full traceback.

```Test run fine with the new patch added.
