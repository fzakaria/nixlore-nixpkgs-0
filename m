From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox-GuestAdditions: VMSVGA broken again in unstable
Date: Tue, 12 Aug 2025 01:42:19 +0000
Message-ID: <432883.c3177414028@nixpkgs.nixlore.dev>
In-Reply-To: <432883@nixpkgs.nixlore.dev>
References: <432883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432883#issuecomment-3177414028
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the [conversation](https://gitlab.archlinux.org/archlinux/packaging/packages/xf86-video-vmware/-/issues/3) over on the Arch side from a couple months ago, I stumbled upon simply using the Xorg modesetting driver instead of this vmware specific one.  For me, that seems to work great (using the VMSVGA controller in VirtualBox; VBoxSVGA doesn't seem to be happy with the vmwgfx driver as my screen goes black when it initializes and I lose access to the guest at that point).

So, to your point, it might be that this driver will need to go away entirely now if it doesn't work without the now missing Mesa functionality.  I'll leave this open for now until it's decided what to do with it.  But clearly using modesetting is the way forward.
