From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Fri, 25 Sep 2026 13:54:58 +0000
Message-ID: <563922.rc4105208296@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4105208296
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -337,7 +337,7 @@ let
>              ${if share.writable then "--writeback" else "--readonly"} \
>              --sandbox=none \
>              --seccomp=none \
> -            --cache=always \
> +            ${lib.optionalString (share.cache != null) "--cache=${share.cache} \\"}

This doesn't work. Because if cache is null this will be an empty line and thus virtiofsd is not (correctly) executed.
