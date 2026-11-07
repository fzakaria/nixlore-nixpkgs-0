From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Sat, 07 Nov 2026 15:27:02 +0000
Message-ID: <579213.c6708984548@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#issuecomment-6708984548
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work, @ccicnce113424 .

As far as I can tell, the vulnerability is no longer present.

Do [the line `if (geteuid() == getuid())` and its comment "The override is ignored for processes..."](https://github.com/NixOS/nixpkgs/blob/00bd632aa8c4e8c60d402c1034bd96965d20a68f/pkgs/applications/virtualization/virtualbox/extpack-relocation.patch#L72-L86) have any purpose?  Is there any situation where it would actually deny operation?  My reading of the source is that VirtualBox already dropped privileges when reaching that line, so it is always `true`.

I'm wondering why there need to be separate wrappers for the suid=hardening and the non-suid=non-hardening cases.

I'm also wondering why the qt-wrapping has to happen outside of the original virtualbox package, where it used to be.  For non-hardened VirtualBox, this might cause a regression: Before the pull request at hand, the build recipe [used to wrap `VirtualBoxVM` in what is now called the "unwrapped" package](https://github.com/NixOS/nixpkgs/blob/b95002873b2e7729af12c4f0e5b5ada35a5e3d9d/pkgs/applications/virtualization/virtualbox/default.nix#L399).  The pull request [moves that wrapping into the `symlinkJoin`](https://github.com/NixOS/nixpkgs/blob/00bd632aa8c4e8c60d402c1034bd96965d20a68f/pkgs/applications/virtualization/virtualbox/default.nix#L475), but I fear that's too late: [The background process `VBoxSVC` calls `VirtualBoxVM` from the "unwrapped" package](https://github.com/VirtualBox/virtualbox/blob/1a6d24cb4a45f57aabfbad86811553e004f060f7/src/VBox/Main/src-all/MachineLaunchVMCommonWorker.cpp#L103), hence the now unwrapped `VirtualBoxVM`; the wrapped `VirtualBoxVM` in the `symlinkJoin` is probably referenced by nobody.  The hardened package/installation doesn't suffer from this, [as it patches the path retrival to point to `/run/wrappers/bin`](https://github.com/NixOS/nixpkgs/blob/b95002873b2e7729af12c4f0e5b5ada35a5e3d9d/pkgs/applications/virtualization/virtualbox/hardened.patch#L87).
