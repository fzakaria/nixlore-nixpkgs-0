From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Wed, 19 Nov 2025 20:28:44 +0000
Message-ID: <454660.rc2543464040@nixpkgs.nixlore.dev>
In-Reply-To: <454660.rc2542999063@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.rc2542999063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2543464040
X-GitHub-Login: EclStas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix

Yeah this is quite strange! 

When I build chipsec locally and run `find $(nix build .#linuxKernel.packages.linux_6_12.chipsec --print-out-paths) -name "chipsec.ko`
I get `/nix/store/.../lib/python3.13/site-packages/chipsec/helper/linux/chipsec.ko`.

On the other hand inside the test (I connected to it interactively) the chipsec kernel module is nowhere to be found?
I've also tried to package it up into a bootable ISO, and chipsec was loading the module just fine.
