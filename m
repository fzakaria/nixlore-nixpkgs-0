From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-2: add x-initrd.mount to nixStoreMountOpts
Date: Fri, 11 Sep 2026 09:40:17 +0000
Message-ID: <560805.c5632545965@nixpkgs.nixlore.dev>
In-Reply-To: <560805@nixpkgs.nixlore.dev>
References: <560805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560805#issuecomment-5632545965
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hold on, does this actually work? I understand nixStoreMountOpts are used for a bind mount only. Does that properly protect the underlying mount of a disk?

The only reason we still got this warning from systemd about being unable to properly unmount the disk is because we remount /nix/store without x-initrd.mount in the activation script/nixos-init. The underlying disk is always "protected" with x-initrd.mount because our [fileSystems attr always adds it for /nix/store](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L98) and /.
