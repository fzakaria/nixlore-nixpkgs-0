From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Sun, 10 May 2026 16:56:50 +0000
Message-ID: <501336.c4415831883@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4415831883
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in a similar situation as @th3voic3, I'm using impermanence but have the entire /var/lib/libvirtd directory persisted. The main difference is I'm also using NixVirt to manage my guests in my config. At every boot or when doing a rebuild, libvirtd.service fails to start due to /var/lib/libvirt/secrets/secrets-encryption-key existing. I have to remove that file, and then I can get libvirtd.service to boot just fine.

I tried working around the issue by adding a preStart command to the libvirtd.service file but that only seemed to make things worse. https://git.sr.ht/~vendion/vendionOS/tree/375e81db885db361c53f6e3b085ed8dd411d08dc/item/hosts/common/optional/virtualization/libvirt.nix#L162
