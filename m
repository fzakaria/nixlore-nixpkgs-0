From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] various: lib usage improvements - prefer `removeAttrs` over `filterAttrs`
Date: Mon, 27 Oct 2025 09:52:22 +0000
Message-ID: <455787.rc2465043058@nixpkgs.nixlore.dev>
In-Reply-To: <455787.rc2465040512@nixpkgs.nixlore.dev>
References: <455787@nixpkgs.nixlore.dev> <455787.rc2465040512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455787#discussion_r2465043058
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1246,7 +1246,7 @@ in
>  
>      boot.initrd.systemd.services =
>        let
> -        devicesWithClevis = filterAttrs (device: _: (hasAttr device clevis.devices)) luks.devices;
> +        devicesWithClevis = removeAttrs luks.devices (attrNames clevis.devices);

We could also use `intersectAttrs` which is `O(n log m)` (same as filterAttrs or removeAttrs repectively)
