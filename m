From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Tue, 17 Nov 2026 16:25:15 +0000
Message-ID: <478796.rc4602488729@nixpkgs.nixlore.dev>
In-Reply-To: <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev> <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#discussion_r4602488729
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -347,17 +347,7 @@ lib.makeOverridable (
> [...]
> -                    { config, pkgs, ... }:
> -                    {
> -                      boot.kernelPatches = [
> -                        (builtins.seq config.boot.kernelPackages.kernel.version { patch = pkgs.emptyFile; })
> -                      ];
> -                    }
> -                  )).config.boot.kernelPackages.kernel.outPath
> -                  emptyFile;

Pretty sure this is an accidentally skipped test.
