From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Mon, 22 Sep 2025 22:20:52 +0000
Message-ID: <433154.rc2370429915@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2356750046@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2356750046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2370429915
X-GitHub-Login: nikstur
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

This is just used in a test, not for displaying anything to the user.
