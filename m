From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 19:36:15 +0000
Message-ID: <563922.rc4030033207@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4029635975@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4029635975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4030033207
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -585,6 +585,25 @@ in
>            options.writable = lib.mkEnableOption "" // {
>              description = "Whether the directory is writable on the host and guest.";
>            };
> +          options.cache = mkOption {

Yes that's a good point. I guess I always assumed that readonly implies it also on the host. And this is also how the writable option is written: 

> Whether the directory is writable on the host and guest.

So I think this is a reasonable assumption for us. If you care about consistency between guest and host you will have a writable directory. If not, it's readonly on both.
