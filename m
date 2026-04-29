From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Wed, 29 Apr 2026 19:09:41 +0000
Message-ID: <512148.rc3163529364@nixpkgs.nixlore.dev>
In-Reply-To: <512148.rc3121639703@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev> <512148.rc3121639703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#discussion_r3163529364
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

> I prefer to install the targets separately than removing the folder.

Alright, I'll change it!

> An even better approach would be to create a ticket or PR that only add install-vboxvideo to the install phase upstream if kernel < 7

I'll also take care of that!
