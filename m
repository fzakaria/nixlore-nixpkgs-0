From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sun, 26 Jul 2026 20:45:18 +0000
Message-ID: <508608.rc3653396133@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3653396133
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -229,6 +332,18 @@ in
>            ) passwordFiles
>          )
>        ))
> +
> +      (lib.mkIf (immutableEtc && !cfg.static) {

This special casing doesn't make sense to me. Whether the /etc is actually immutable or not doesn't really matters. The only thing that matters is whether passwordFiles is /etc or not. If it is not, we need to bind mount the files from the configured location to /etc.
