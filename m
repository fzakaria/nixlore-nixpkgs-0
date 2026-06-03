From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: allow customizing tmpfs options
Date: Wed, 03 Jun 2026 03:49:50 +0000
Message-ID: <495404.rc3345790400@nixpkgs.nixlore.dev>
In-Reply-To: <495404.rc3293550761@nixpkgs.nixlore.dev>
References: <495404@nixpkgs.nixlore.dev> <495404.rc3293550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495404#discussion_r3345790400
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -60,25 +60,52 @@ in
> [...]
> +        '';
> +      };
>      };
>    };
>  
>    config = {
> -    # When changing remember to update /tmp mount in virtualisation/qemu-vm.nix
> +    boot.tmp.tmpfsFinalOptions = [

Hmm I am not sure how this works, can you clarify please? Since the default will always be the same value, it will mean that the user can't do for example `boot.tmp.tmpfsOptions = [ ];` to enable suid and dev on it. It will always have nosuid and nodev so the user can't customise it completely.

I agree a `tmpfsFinalOptions` is kind of ugly but I don't know how else to do it here other than passing the final value around as an option to the qemu module. Since I don't want the logic to be duplicated between them.
