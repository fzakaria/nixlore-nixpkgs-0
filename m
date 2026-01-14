From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: allow setting virtualOwner to null
Date: Wed, 14 Jan 2026 07:54:26 +0000
Message-ID: <479944.rc2689360408@nixpkgs.nixlore.dev>
In-Reply-To: <479944.rc2689184062@nixpkgs.nixlore.dev>
References: <479944@nixpkgs.nixlore.dev> <479944.rc2689184062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479944#discussion_r2689360408
X-GitHub-Login: jian-lin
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

I do not quite follow.  AFAIC, the type of `users.users.*.name` [is][0] [passwdEntry][1] `str`, which is not what you describe.

There seems to be lots of "unnecessary" quotes in the module.  I am not a fan of changing only one of them, which makes the module less consistent.

My time for this PR is limited so I would like to keep the scope/diff of this PR as small as possible.  We can always iterate later, right?

[1]: https://github.com/NixOS/nixpkgs/blob/d946acff0e5225bc877b7218665993e1c2a36425/lib/types.nix#L607
[0]: https://github.com/NixOS/nixpkgs/blob/7e18ee6a82a211d15c424ece27762f693d9ee887/nixos/modules/config/users-groups.nix#L149
