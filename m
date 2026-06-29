From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/vmware-guest.nix: Unable to mount filesystem after flake update
Date: Mon, 29 Jun 2026 09:30:08 +0000
Message-ID: <536590.c4830954825@nixpkgs.nixlore.dev>
In-Reply-To: <536590@nixpkgs.nixlore.dev>
References: <536590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536590#issuecomment-4830954825
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vmware/open-vm-tools/blob/1634dfb42f723d2c1b3b6cf2696efc82407fae5b/open-vm-tools/vmhgfs-fuse/config.c#L135-L145
https://github.com/NixOS/nixpkgs/blob/e73de5be04e0eff4190a1432b946d469c794e7b4/pkgs/by-name/op/open-vm-tools/package.nix#L134-L136

The substitute should probably point to `/run/wrappers/bin/fusermount3`, then setting `programs.fuse.enable = true;` could actually do something.

I do not see vmhgfs-fuse being touched in #526161
