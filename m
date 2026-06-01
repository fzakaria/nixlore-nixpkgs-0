From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: accept path-typed options
Date: Mon, 01 Jun 2026 20:12:05 +0000
Message-ID: <526839.rc3336867710@nixpkgs.nixlore.dev>
In-Reply-To: <526839.patch.ef4ab8eaaa66@nixpkgs.nixlore.dev>
References: <526839@nixpkgs.nixlore.dev> <526839.patch.ef4ab8eaaa66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526839#discussion_r3336867710
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -26,6 +26,8 @@ let
>            toString v
>          else if lib.isString v then
>            v
> +        else if lib.isPath v then
> +          v

Does it not need stringifying? i.e.
```suggestion
          "${v}"
```
