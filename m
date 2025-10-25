From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: fix nvidia support
Date: Sat, 25 Oct 2025 11:33:18 +0000
Message-ID: <453147.rc2462729004@nixpkgs.nixlore.dev>
In-Reply-To: <453147.patch.d2c39d0a24fe@nixpkgs.nixlore.dev>
References: <453147@nixpkgs.nixlore.dev> <453147.patch.d2c39d0a24fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453147#discussion_r2462729004
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/coolercontrol.nix b/nixos/modules/programs/coolercontrol.nix
> @@ -13,18 +13,15 @@ in
> [...]
> -          Enable support for Nvidia GPUs.
> -        '';
> -      };
>      };
>    };
>  
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "programs" "coolercontrol" "nvidiaSupport" ] ''

Just adding a quick note here so we know when this option was added and thus when it's fine to drop it completely.

(I don't know if this is really an established practice for module stuff, but it is with package deprecations/removals - see i.e. the changes to `pkgs/top-level/aliases.nix` in https://github.com/NixOS/nixpkgs/commit/a780e166886ebae6b6adfbe124244282e54d2fc8.)

```suggestion
    # Added 2025-10-25
    (lib.mkRemovedOptionModule [ "programs" "coolercontrol" "nvidiaSupport" ] ''
```
