From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: Add option to limit scrub throughput
Date: Fri, 03 Oct 2025 10:31:29 +0000
Message-ID: <447954.rc2401481122@nixpkgs.nixlore.dev>
In-Reply-To: <447954.rc2400385508@nixpkgs.nixlore.dev>
References: <447954@nixpkgs.nixlore.dev> <447954.rc2400385508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447954#discussion_r2401481122
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -65,6 +65,16 @@ in
>          '';
>        };
>  
> +      limit = mkOption {
> +        default = null;
> +        type = types.nullOr (types.strMatching "[0-9]+[KMGT]?");

That's definitely a possibility. Technically, then users could not specify a limit of less than one Kilobyte per second, which btrfs accepts. But this is obviously barely helpful.
