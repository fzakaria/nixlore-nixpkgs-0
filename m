From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 05 Aug 2026 20:48:07 +0000
Message-ID: <524127.rc3723909287@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3671375148@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3671375148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3723909287
X-GitHub-Login: BenRaz123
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

@h7x4 This is actually a really good idea.

In order to run `lpadmin` commands, the user simply needs to be part of the `lpadmin` group. 

So, running these services as root is overkill.

I would support changing these services to use a dynamic user who has lpadmin group but such a change would be out of the scope of this PR, unfortunately.
