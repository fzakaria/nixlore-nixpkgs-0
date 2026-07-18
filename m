From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sat, 18 Jul 2026 11:18:05 +0000
Message-ID: <508608.rc3608242401@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3608242401
X-GitHub-Login: nikstur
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

Why don't we just write the files normally in this case? We don't need to bind mount them at all. This is also only relevant for the nieche static use case.
