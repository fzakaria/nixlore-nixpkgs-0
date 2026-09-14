From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 03:48:24 +0000
Message-ID: <540675.rc4002066951@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002066951
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -26,16 +26,65 @@ let
> [...]
> +        '';
> +      };
> +
> +      musage = mkOption {
> +        default = 20;
> +        type = types.ints.between 0 100;
> +        description = ''
> +          Relocate metadata block groups with usage under this percentage.

```suggestion
          Relocate metadata block groups with usage under this percentage.
          Lower values mean cheaper, faster balances that only touch
          near-empty chunks; higher values reclaim more space but take longer.
```
