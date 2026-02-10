From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/azure-image: add additionalSize option
Date: Tue, 10 Feb 2026 09:54:53 +0000
Message-ID: <485252.c3876563896@nixpkgs.nixlore.dev>
In-Reply-To: <485252@nixpkgs.nixlore.dev>
References: <485252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485252#issuecomment-3876563896
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make-disk-image.nix` does indeed take an `additionalDiskSpace` parameter, so my first approach was to just pass it through (add it to the `inherit diskSize`, à la proxmox image). The problem with that approach is that this applies before calling `qemu-img convert` in Azure builder's `postVM` step, which fails if the image is too large. For this same reason `virtualisation.diskSize` does not work.
Extending the `vhd` after `convert` is the best solution I can come up with.
