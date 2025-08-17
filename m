From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: replace fakeroot with unshare
Date: Sun, 17 Aug 2025 00:39:27 +0000
Message-ID: <434122.rc2280663505@nixpkgs.nixlore.dev>
In-Reply-To: <434122.rc2280219604@nixpkgs.nixlore.dev>
References: <434122@nixpkgs.nixlore.dev> <434122.rc2280219604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434122#discussion_r2280663505
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-btrfs-fs.nix b/nixos/lib/make-btrfs-fs.nix
> @@ -58,7 +58,17 @@ pkgs.stdenv.mkDerivation {
>      cp ${sdClosureInfo}/registration ./rootImage/nix-path-registration
>  
>      touch $img
> -    faketime -f "1970-01-01 00:00:01" fakeroot mkfs.btrfs -L ${volumeLabel} -U ${uuid} -r ./rootImage --shrink $img

Yes. I have updated the pull request to implement this change. It is simpler and more performant.
