From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: use writableTmpDirAsHomeHook when pulling Helm charts
Date: Thu, 04 Sep 2025 13:54:31 +0000
Message-ID: <440157.rc2322263682@nixpkgs.nixlore.dev>
In-Reply-To: <440157.patch.afb310579161@nixpkgs.nixlore.dev>
References: <440157@nixpkgs.nixlore.dev> <440157.patch.afb310579161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440157#discussion_r2322263682
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -83,6 +83,8 @@ let
>            kubernetes-helm
>            cacert
>          ];
> +        # Let Helm write temporary data to the builder
> +        HOME = "/build";

Can you try to add `writableTmpDirAsHomeHook` inside of `nativeBuildInputs`?
