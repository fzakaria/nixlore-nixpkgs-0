From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 20:47:53 +0000
Message-ID: <433154.rc2356750046@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356750046
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/proc_mounts.rs b/pkgs/by-name/ni/nixos-init/src/proc_mounts.rs
> @@ -0,0 +1,103 @@
> [...]
> +            debugfs /sys/kernel/debug debugfs rw,nosuid,nodev,noexec,relatime 0 0
> +            tracefs /sys/kernel/tracing tracefs rw,nosuid,nodev,noexec,relatime 0 0
> +        "};
> +
> +        let mounts = Mounts::parse(s)?;
> +        if let Some(nix_store_mount) = mounts.find_mountpoint("/nix/store") {
> +            println!("{nix_store_mount:?}");
> +            println!("{:?}", nix_store_mount.mntopts);

Nit: a `impl fmt::Display for MntOpts` definition would allow a less ugly print
