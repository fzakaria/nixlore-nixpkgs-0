From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: replace fakeroot with unshare
Date: Sat, 16 Aug 2025 04:00:37 +0000
Message-ID: <434122.rc2280219043@nixpkgs.nixlore.dev>
In-Reply-To: <434122.patch.a23bd0e8b81e@nixpkgs.nixlore.dev>
References: <434122@nixpkgs.nixlore.dev> <434122.patch.a23bd0e8b81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434122#discussion_r2280219043
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-btrfs-fs.nix b/nixos/lib/make-btrfs-fs.nix
> @@ -58,7 +58,17 @@ pkgs.stdenv.mkDerivation {
>      cp ${sdClosureInfo}/registration ./rootImage/nix-path-registration
>  
>      touch $img
> -    faketime -f "1970-01-01 00:00:01" fakeroot mkfs.btrfs -L ${volumeLabel} -U ${uuid} -r ./rootImage --shrink $img
> +    proot -0 \
> +      -r ./ \
> +      -b /nix/store \
> +      -b ${btrfs-progs}\bin\mkfs.btrfs \

Backslashes? Bash is unescaping this to `${btrfs-progs}binmkfs.btrfs` presumably. So this line probably just isn't doing anything.
