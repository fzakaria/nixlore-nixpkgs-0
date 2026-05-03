From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv/check-meta: various performance cleanups
Date: Sun, 03 May 2026 12:16:33 +0000
Message-ID: <514492.rc3178095351@nixpkgs.nixlore.dev>
In-Reply-To: <514492.rc3178080760@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev> <514492.rc3178080760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492#discussion_r3178095351
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -387,10 +387,13 @@ let
> [...]
>    checkOutputsToInstall =
>      attrs:
> -    let
> -      actualOutputs = attrs.outputs or [ "out" ];
> -    in
> -    any (output: !elem output actualOutputs) (attrs.meta.outputsToInstall or [ ]);
> +    attrs.meta ? outputsToInstall
> +    && !(

Done.
