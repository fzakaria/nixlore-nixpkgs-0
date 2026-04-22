From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Wed, 22 Apr 2026 10:33:18 +0000
Message-ID: <512148.rc3123293002@nixpkgs.nixlore.dev>
In-Reply-To: <512148.rc3121639703@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev> <512148.rc3121639703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#discussion_r3123293002
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -96,6 +98,10 @@ stdenv.mkDerivation {
>    ]
>    ++ kernel.moduleBuildDependencies;
>  
> +  postUnpack = lib.optionalString (!hasVboxVideo) ''
> +    rm -rf src/vboxguest-${virtualboxVersion}_NixOS/vboxvideo
> +  '';
> +

We need to remove the vboxvideo folder because it doesn't compile at all with kernel 7.0. `make`skips the build for it, but `make install` tries to build it anyway.

Removing the folder was the only way I got it to skip building vboxvideo. We could install the targets separately, but I think that's worse.

https://github.com/VirtualBox/virtualbox/issues/582#issuecomment-4056026673

https://github.com/VirtualBox/virtualbox/blob/9146011be7d0e8c8672ac94352674e580d3d416a/src/VBox/Additions/linux/Makefile
