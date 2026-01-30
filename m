From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Fri, 30 Jan 2026 09:09:00 +0000
Message-ID: <484655.rc2745319040@nixpkgs.nixlore.dev>
In-Reply-To: <484655.patch.9aa7cc01ab61@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.patch.9aa7cc01ab61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2745319040
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -73,7 +73,9 @@ buildDunePackage (finalAttrs: {
>    ];
>  
>    doCheck =
> -    !(
> +    # Checks fail with cmdliner ≥ 2.0
> +    false
> +    && !(

cc @filipeom, we should promote the tests while using cmdliner.2.0 on smtml to avoid this (I guess the display of manpages changed)
