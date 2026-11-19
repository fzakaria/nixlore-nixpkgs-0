From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 01:41:33 +0000
Message-ID: <590151.rc4623275149@nixpkgs.nixlore.dev>
In-Reply-To: <590151.rc4622564155@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev> <590151.rc4622564155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4623275149
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -359,13 +359,39 @@ in
> [...]
> +
> +          Thus it is recommended to keep this option disabled, keeping the protection.
> +
> +          However, on machines where the mentioned situations are unlikely,
> +          you may enable this option to avoid failing boots after having used
> +          the pool on another machine and forgotten `zpool export`, such as
> +          on headless servers whose boot you may sometimes need to fix by
> +          mounting their root filesystems on another server.

That situation you're mentioning should happen rarely, and if it does running `zfs export` is easy. Then reboot without `-f` will just workTM.
To make that even less of an issue, I think the live ISO should auto `zpool export -a` as was discussed [previously](https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3251355188#:~:text=%20We%20can%20just%20run%20zpool%20export%20-a%20on%20installer%20shutdown.).

Agreeing on how to use `-f` doesn't matter for this specific change, you do you, but I do think it matters we don't recommend anything potentially unsafe. IMO, if a user wants to make that decision they should understand the ins and outs, and not do it because the docs said so.
