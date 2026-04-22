From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Wed, 22 Apr 2026 04:59:02 +0000
Message-ID: <512148.rc3121639703@nixpkgs.nixlore.dev>
In-Reply-To: <512148.patch.35f917effbe0@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev> <512148.patch.35f917effbe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#discussion_r3121639703
X-GitHub-Login: FriedrichAltheide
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

Could we simply blocklist the `vboxvideo` kernel module in the guest-additions nixos module? That way we would have less different virtualbox guest addition builds
