From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Sun, 04 Oct 2026 18:34:01 +0000
Message-ID: <566013.rc4178814830@nixpkgs.nixlore.dev>
In-Reply-To: <566013.patch.e57f7f9d829e@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev> <566013.patch.e57f7f9d829e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#discussion_r4178814830
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -288,14 +288,22 @@ Once complete, you can follow with
> [...]
>  
>      ```ShellSession
> -    # mkfs.ext4 -L nixos /dev/sda1
> +    # mkfs.ext4 -L nixos -i 8192 /dev/sda1
>      ```
>  
> +    ::: {.note}
> +    If your disk won't primarily be used to store your Nix store with it's many small

````suggestion
Keep the default bytes-per-inode ratio if your disk does not hold the Nix store.
This gives you roughly 1.6% more available space:

```bash
mkfs.ext4 -L nixos /dev/sda1
```
````

Instead of "you can consider using" just say it directly, as shown.
Either restate the command or say what parameter needs to be added/dropped.

Usually we assume competency about linux, but for installation & partitioning i feel like we should do a bit more handholding
