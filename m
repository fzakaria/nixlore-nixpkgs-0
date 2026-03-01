From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 01 Mar 2026 19:10:03 +0000
Message-ID: <495581.rc2869680024@nixpkgs.nixlore.dev>
In-Reply-To: <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r2869680024
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -313,12 +317,19 @@ in
> [...]
> +
> +          To quote ZFS devs:
> +
> +          "my advice was, is, and remains don't hibernate with ZFS"
> +          https://github.com/openzfs/zfs/issues/14118#issuecomment-1301576647
> +
> +          "Maybe one more remark regarding just how brittle hibernation currently is [...]"
> +          https://github.com/openzfs/zfs/issues/260#issuecomment-982142240

```suggestion
          Allow hibernation (suspend to disk) support. This is generally considered **UNSAFE**, is not well supported by openzfs, and could lead to corruption and data loss.
```

I think this is sufficient and clear enough, without needing to link to tickets and provide quotes.
