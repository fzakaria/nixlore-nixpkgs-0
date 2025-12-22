From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Calamares FileSystemType Chooser
Date: Mon, 22 Dec 2025 06:04:23 +0000
Message-ID: <457135.c3680607610@nixpkgs.nixlore.dev>
In-Reply-To: <457135@nixpkgs.nixlore.dev>
References: <457135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457135#issuecomment-3680607610
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to successfully test all fs install options except btrfs: https://termbin.com/oxs1

This is a known [issue](https://github.com/NixOS/nixpkgs/issues/53177):  https://discourse.nixos.org/t/any-plans-to-expand-the-btrfs-options-in-calamares-config/39749  
The problem is `nixos-generate-config` doesn't handle btrfs subvolumes well. It generates incorrect subvol options and GRUB installer fails. I am planning on correcting the subvol names in _hardware-configuration.nix_ Will look into that later this week.
