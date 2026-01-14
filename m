From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: allow setting virtualOwner to null
Date: Wed, 14 Jan 2026 06:55:19 +0000
Message-ID: <479944.rc2689184062@nixpkgs.nixlore.dev>
In-Reply-To: <479944.patch.17256403d085@nixpkgs.nixlore.dev>
References: <479944@nixpkgs.nixlore.dev> <479944.patch.17256403d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479944#discussion_r2689184062
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -322,7 +322,9 @@ let
>                RemainAfterExit = true;
>              };
>              script = ''
> -              ip tuntap add dev "${i.name}" mode "${i.virtualType}" user "${i.virtualOwner}"
> +              ip tuntap add dev "${i.name}" mode "${i.virtualType}" ${

You can use `formatIpArgs` to make this a bit cleaner.
