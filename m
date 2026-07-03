From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yggdrasil: Fix stray 0-byte /private-key file
Date: Fri, 03 Jul 2026 13:16:16 +0000
Message-ID: <538065.rc3520083233@nixpkgs.nixlore.dev>
In-Reply-To: <538065.patch.fa01843a3b78@nixpkgs.nixlore.dev>
References: <538065@nixpkgs.nixlore.dev> <538065.patch.fa01843a3b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538065#discussion_r3520083233
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -33,17 +33,15 @@ let
>      else
>        null;
>  
> -  # Build base configuration with systemd credential path override
> +  # Read the key straight from the credentials dir; bind-mounting it onto a

We don't need that comment in here, it might be good to have something like this in the commit message, but for someone reading the nixos module code it provides zero value, they won't wake up and decide to start using `BindReadOnlyPaths`.
