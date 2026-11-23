From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anylinuxfs: init at 0.21.1
Date: Mon, 23 Nov 2026 01:18:14 +0000
Message-ID: <591763.c7089036804@nixpkgs.nixlore.dev>
In-Reply-To: <591763@nixpkgs.nixlore.dev>
References: <591763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591763#issuecomment-7089036804
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the package @fractuscontext!

My main concern is the guest kernel and modules.squashfs, which are prebuilt binaries from the nohajc/libkrunfw fork. they are pinned by hash but can't be audited from here, and the kernel runs inside the vm that touches the mounted disks. i also couldn't find a ci run for the rev2 release, so i can't tie those assets to the public source.
The fork is just a kernel config plus a few patches on top of libkrunfw, so building it from source like `pkgs/by-name/li/libkrunfw` does looks doable. the zfs modules are the tricky part, since the build scripts expect an unpinned zfs checkout next to the kernel tree, and one patch relaxes EXPORT_SYMBOL_GPL for the neon symbols. not sure how that interacts with meta.license.
If a source build isn't feasible it would be good to explain why in a comment.
