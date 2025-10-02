From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: Add option to limit scrub throughput
Date: Thu, 02 Oct 2025 23:24:37 +0000
Message-ID: <447954.rc2400385508@nixpkgs.nixlore.dev>
In-Reply-To: <447954.patch.e07671cc0d1f@nixpkgs.nixlore.dev>
References: <447954@nixpkgs.nixlore.dev> <447954.patch.e07671cc0d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447954#discussion_r2400385508
X-GitHub-Login: h7x4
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

What happens if the `[KMGT]` is omitted?

```suggestion
        type = types.nullOr (types.strMatching "[0-9]+[KMGT]");
```
