From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: fix compatibility with systemd in initrd
Date: Sun, 08 Mar 2026 16:22:55 +0000
Message-ID: <494001.rc2902057046@nixpkgs.nixlore.dev>
In-Reply-To: <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
References: <494001@nixpkgs.nixlore.dev> <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494001#discussion_r2902057046
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
> @@ -74,5 +74,39 @@ in
> [...]
> +            mode = "0755";
> +            user = "root";
> +          };
> +        };
> +        # During switch-root, base_filesystem_create_fd() creates a symlink
> +        # /bin -> /usr/bin. systemd-fstab-generator then canonicalizes the /bin
> +        # fstab entry through this symlink, producing a duplicate
> +        # usr-bin.mount.

```suggestion
        # During switch-root, base_filesystem_create_fd() creates a symlink
        # /bin -> /usr/bin if /bin does not exist. systemd-fstab-generator then canonicalizes the /bin
        # fstab entry through this symlink, producing a duplicate
        # usr-bin.mount. Create /bin to avoid this behaviour.
```
