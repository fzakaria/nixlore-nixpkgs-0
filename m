From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/etc/etc: Specified symlinks not put in /etc bindmount
Date: Mon, 08 Jun 2026 21:52:27 +0000
Message-ID: <505475.c4653868534@nixpkgs.nixlore.dev>
In-Reply-To: <505475@nixpkgs.nixlore.dev>
References: <505475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505475#issuecomment-4653868534
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think that we should extend the current reconciliation function to not only clear opaque markers, but also remove from the upperdir any files that shadow things in the nixos-managed metadata. This would ensure that declaratively managed files always take over user modifications in the upperdir.
> 
> I'm actually not convinced by this. If you want a mutable /etc, you will need to take care of it and shouldn't expect NixOS to magically fix these things. What the Perl script did was a very weird mix of allowing mutable files and not allowing them. I would not want to introduce this complexity into the overlay etc mechanism. If you want an immutable etc you should just use the immutable variant (and we should invest our energy into making an immutable etc easy to use).

If we do that, then the mutable etc becomes pretty much unusable. What we do now is basically unsound, we take an existing upperdir and put it on top of a new, incompatible lowerdir. This is not really how overlayfs is supposed to be used and there is no practical way to fix the issues it causes.
