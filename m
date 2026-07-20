From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Mon, 20 Jul 2026 14:38:13 +0000
Message-ID: <508608.rc3615106502@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3608242401@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3608242401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3615106502
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -229,6 +320,20 @@ in
>            ) passwordFiles
>          )
>        ))
> +
> +      (lib.mkIf needsSubIdBind (
> +        # Empty regular-file bind targets for the real subuid/subgid.

Because `newuidmap` doesn't follow symlinks, so when an alternative location to store these files is set, we need to bind mount them to /etc.
Maybe we can just use a systemd mount unit for the mutable case though, and disallow auto ranges in the immutable case? That would simplify things a lot.
