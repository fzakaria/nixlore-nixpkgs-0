From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Mon, 14 Sep 2026 20:24:14 +0000
Message-ID: <552774.c5670305160@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5670305160
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.qemu.org/docs/master/system/devices/virtio/vhost-user.html#shared-memory-object
> In order for the daemon to access the VirtIO queues to process the requests it needs access to the guest’s address space. This is achieved via the memory-backend-file, memory-backend-memfd, or memory-backend-shm objects. A reference to a file-descriptor which can access this object will be passed via the socket as part of the protocol negotiation.
Currently the shared memory object needs to match the size of the main system memory as defined by the -m argument.

So, since we're using `vhost-fs-user` now, we should also enable [`enableSharedMemory`](https://github.com/NixOS/nixpkgs/blob/8914734fb8d007bdce8b9fbaf3458527c8174787/nixos/modules/virtualisation/qemu-vm.nix#L1281-L1284) by default? This works for @fricklerhandwerk's reproducer.
