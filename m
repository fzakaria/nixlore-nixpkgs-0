From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 19:09:14 +0000
Message-ID: <563922.rc4029799713@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4029635975@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4029635975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4029799713
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -585,6 +585,25 @@ in
>            options.writable = lib.mkEnableOption "" // {
>              description = "Whether the directory is writable on the host and guest.";
>            };
> +          options.cache = mkOption {

Not writable means the guest cannot write to the mount, but does it mean mean the contents are immutable? I thought the host could still write to it. "always" only seems correct for situations where you know the application, such as mounting the host's nix store, which is (sort of) immutable.
