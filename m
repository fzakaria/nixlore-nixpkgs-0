From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Mon, 30 Mar 2026 16:18:59 +0000
Message-ID: <504293.rc3010833168@nixpkgs.nixlore.dev>
In-Reply-To: <504293.patch.f0595626ae67@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.patch.f0595626ae67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3010833168
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -137,10 +138,25 @@ let
>      "ezlib"
>    ];
>  
> +  # Required now since the Makefile doesn’t make this an optional dependency
> +  # despite every indication that it should be. Hopefully this is temporary.
> +  # See: https://github.com/processone/ejabberd/issues/4554
> +  invitePageDeps = {
> +    # Ideally this could be removed too as jQuery isn’t Bootstrap 5.x requirement

JQuery is used here: https://github.com/processone/ejabberd/blob/26.03/priv/mod_invites/static/invite.js#L93
