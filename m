From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-2: add x-initrd.mount to nixStoreMountOpts
Date: Tue, 15 Sep 2026 09:12:12 +0000
Message-ID: <560805.c5677685392@nixpkgs.nixlore.dev>
In-Reply-To: <560805@nixpkgs.nixlore.dev>
References: <560805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560805#issuecomment-5677685392
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I don't think this is true, @nikstur. The x-initrd.mount option only prevents the mount from [being stopped on the way to umount.target](https://github.com/systemd/systemd/blob/eff9446d505d62c075bed37d606860b38cfe51fb/src/core/mount.c#L492-L507) (x-initrd.mount is one of the things that [makes a mount "extrinsic"](https://github.com/systemd/systemd/blob/eff9446d505d62c075bed37d606860b38cfe51fb/src/shared/fstab-util.c#L74-L97)). But systemd-shutdown still goes on an unmounting spree before pivoting to exitrd, which uses [a different check](https://github.com/systemd/systemd/blob/eff9446d505d62c075bed37d606860b38cfe51fb/src/shutdown/umount.c#L178-L183), and that's what this patch still defends us against. It's necessary to keep /nix/store mounted at this point for the same reason that it's necessary to keep /usr mounted at this point, i.e. the host binaries should still function until the actual pivot to the exitrd, and the exitrd (or kernel in the absence of exitrd) can handle final unmounting.

I look at it this way: 

- We had some observable behaviour we didn't like (error messages when shutting down about not being able to unmount /nix/store)
- We patched systemd to get rid of this error message.
- If we set the x-initrd.mount flag, this observable behaviour stops (this is also what Poettering suggested), i.e. we fixed the reason why we created the patch.
- Thus we should remove the patch.

When I removed the patch and set x-initrd.mount, all our systemd tests pass (including the shutdown test). So I don't see a reason to keep the patch around even if it might in theory be more "correct".
