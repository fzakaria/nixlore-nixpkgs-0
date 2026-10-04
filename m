From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Sun, 04 Oct 2026 18:19:20 +0000
Message-ID: <566013.rc4178769402@nixpkgs.nixlore.dev>
In-Reply-To: <566013.rc4178168427@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev> <566013.rc4178168427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#discussion_r4178769402
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -288,12 +288,14 @@ Once complete, you can follow with
> [...]
> -    that you assign a unique symbolic label to the file system using the
> -    option `-L label`, since this makes the file system configuration
> -    independent from device changes. For example:
> +    that you assign a unique symbolic label to the filesystem using the
> +    option `-L label`, since this makes the filesystem configuration
> +    independent of device changes. Also, since the Nix store contains a
> +    large number of small files it is recommended to lower the bytes-per-inode
> +    ratio with the `-i 8192` option. For example:

It might be beyond the scope of this PR. But fundamentally there should be no long text before the command. Ideally something along:

````md
Create an 'ext4' partition:

```bash
mkfs.ext4 -L nixos -i 8192 /dev/sda1
```

This creates an ext4 partition at /dev/sda1, adds the label "nixos" and `-i` configures our recommended inode ratio. ... (further) 

Leave out `-i` if ... 
````

The current instruction are really wordy and don't add much beyond the command itself.

"It is recommended that you assign a unique symbol label... bla" just duplicates what the command already shows. It would be better if we just show the command first and then explain why it works, or if the user needs to take care about something in particular.
