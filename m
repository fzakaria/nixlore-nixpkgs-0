From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Remove extra merge operator in meta
Date: Fri, 01 Aug 2025 16:32:43 +0000
Message-ID: <430132.rc2248398505@nixpkgs.nixlore.dev>
In-Reply-To: <430132.rc2248367204@nixpkgs.nixlore.dev>
References: <430132@nixpkgs.nixlore.dev> <430132.rc2248367204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430132#discussion_r2248398505
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -576,66 +576,68 @@ let
> [...]
> -          if config.checkMetaRecursively or false then all (d: d.meta.available or true) references else true
> -        );
> -    };
> +    builtins.removeAttrs res [
> +      (optionalString (res.maintainersPosition == null) "maintainersPosition")
> +      (optionalString (res.teamsPosition == null) "teamsPosition")
> +      (optionalString (pos == null) "position")
> +    ];

Oh, this is an interesting idea. I'll try this out later.
