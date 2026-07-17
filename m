From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: support zfs-mount-generator
Date: Fri, 17 Jul 2026 13:43:22 +0000
Message-ID: <517731.rc3603593063@nixpkgs.nixlore.dev>
In-Reply-To: <517731.patch.e54ae7be91e9@nixpkgs.nixlore.dev>
References: <517731@nixpkgs.nixlore.dev> <517731.patch.e54ae7be91e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517731#discussion_r3603593063
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -288,4 +288,36 @@ in
> [...]
> +        "zpool create -O mountpoint=none test /dev/vdb",
> +        # Enable list caching for the test pool.
> +        "mkdir /etc/zfs/zfs-list.cache",
> +        "touch /etc/zfs/zfs-list.cache/test",
> +        "zfs create -o mountpoint=/tmp/foo test/foo",
> +      )
> +      # Wait for the zedlet to update the cache with the new dataset.
> +      machine.wait_until_succeeds("grep -F test/foo /etc/zfs/zfs-list.cache/test", timeout=5)

```suggestion
      machine.wait_until_succeeds("grep -F test/foo /etc/zfs/zfs-list.cache/test", timeout=120)
```

I'd be worried 5 seconds is probably too short for this in build environments with lots of resource contention. This check will run every second, so having a longer timeout will only affect a real test failure. 

Otherwise this looks good and low enough risk we can merge once updated.
