From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Mon, 05 Oct 2026 15:59:35 +0000
Message-ID: <566013.rc4186043821@nixpkgs.nixlore.dev>
In-Reply-To: <566013.rc4186006217@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev> <566013.rc4186006217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#discussion_r4186043821
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -287,22 +287,30 @@ Once complete, you can follow with
> [...]
> +    # mkfs.ext4 -L nixos -i 8192 /dev/sda1
>      ```
>  
> --   For creating swap partitions: `mkswap`. Again it's recommended to
> -    assign a label to the swap partition: `-L label`. For example:
> +    This creates an ext4 partition at `/dev/sda1`, adds the label "nixos"
> +    and `-i` configures our recommended bytes-per-inode ratio. Leave out
> +    `-i 8192` if your disk does not hold the Nix store.

I'd remove that second sentence, because following this tutorial you do will hold the Nix store on that partition.
