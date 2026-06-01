From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: accept path-typed options
Date: Mon, 01 Jun 2026 20:41:39 +0000
Message-ID: <526839.rc3337052122@nixpkgs.nixlore.dev>
In-Reply-To: <526839.rc3336867710@nixpkgs.nixlore.dev>
References: <526839@nixpkgs.nixlore.dev> <526839.rc3336867710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526839#discussion_r3337052122
X-GitHub-Login: r-burns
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

Seems to work fine without the explicit stringification. As-is, specifying a relative file like `Banner = ./my-banner.txt` creates an sshd_config containing e.g. `Banner /nix/store/v63arlz8gx2vvpmvmky3mimqcigyyxyw-my-banner.txt`.
