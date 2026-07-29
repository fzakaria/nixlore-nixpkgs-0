From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 29 Jul 2026 05:51:10 +0000
Message-ID: <524127.rc3671375148@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3671375148
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -130,29 +261,82 @@ in
> [...]
> +        wants = [
> +          "cups.service"
> +        ];
> +        after = [
> +          "cups.service"
> +          "ensure-printers.service"
> +        ];
> +        serviceConfig = {

Feel free to just mark as resolved you don't want to deal with it, but maybe it would be possible to reduce the permissions of both of these services a bit by running them as either the `cups` user or as `DynamicUser` with `SupplementaryGroups` set to either `lp` or `lpadmin` (not entirely sure which is the correct one).
