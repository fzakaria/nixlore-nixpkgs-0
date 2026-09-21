From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-conduit: default database backend to rocksdb on 27.05 or later
Date: Mon, 21 Sep 2026 13:15:37 +0000
Message-ID: <475068.rc4062454847@nixpkgs.nixlore.dev>
In-Reply-To: <475068.rc4061481448@nixpkgs.nixlore.dev>
References: <475068@nixpkgs.nixlore.dev> <475068.rc4061481448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475068#discussion_r4062454847
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
> @@ -106,8 +106,8 @@ in
>                "sqlite"
>                "rocksdb"
>              ];
> -            default = "sqlite";
> -            example = "rocksdb";
> +            default = if lib.versionAtLeast config.system.stateVersion "26.11" then "rocksdb" else "sqlite";
> +            defaultText = lib.literalExpression ''if lib.versionAtLeast config.system.stateVersion "26.11" then "rocksdb" else "sqlite"'';

what do you mean? the warning is not looking at the `stateVersion`. Or do you mean the default is wrong? 
If that's the case, then maybe the warning should be backported to stable, and the default can be changed to `rocksdb` (?)
