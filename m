From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: allow setting virtualOwner to null
Date: Wed, 14 Jan 2026 07:22:26 +0000
Message-ID: <479944.rc2689265982@nixpkgs.nixlore.dev>
In-Reply-To: <479944.rc2689184062@nixpkgs.nixlore.dev>
References: <479944@nixpkgs.nixlore.dev> <479944.rc2689184062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479944#discussion_r2689265982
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

Ah, right. I don't think you need to quote it, though. In NixOS only sane user names are allowed, matching `[a-zA-Z0-9_.][a-zA-Z0-9_.-]*`, so it should't be expanded by the shell.
