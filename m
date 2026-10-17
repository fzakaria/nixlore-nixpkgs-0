From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: use nvidia-modprobe to create device nodes
Date: Sat, 17 Oct 2026 12:47:52 +0000
Message-ID: <574587.r5557825529@nixpkgs.nixlore.dev>
In-Reply-To: <574587@nixpkgs.nixlore.dev>
References: <574587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574587#pullrequestreview-5557825529
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

My understanding of the patch: if `mknod()` fails for any reason other than `EEXIST`, it returns an error. If it gets `EEXIST`, it checks that the existing node is a character device with the right major and minor numbers, and sets `do_mknod` to 0. This way, it avoids removing a node it didn't create if later permission checks fail. Everything here looks correct to me.

I noticed that `nvidia-modprobe` does not apply the `NVreg_DeviceFile*` settings to `/dev/nvidia-uvm` and `/dev/nvidia-uvm-tools`. These files keep the default `root:root` and `0666` permissions. However, this is an upstream "feature", and the current udev rules do the same, so this is fine.

Reviewed-by: edwtjo <edwtjo@users.noreply.github.com>
