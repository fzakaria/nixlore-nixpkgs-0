From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:36:16 +0000
Message-ID: <459543.rc2505178986@nixpkgs.nixlore.dev>
In-Reply-To: <459543.patch.28a6d6b9b9fd@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.patch.28a6d6b9b9fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505178986
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -439,6 +441,8 @@ let
>        isIbusEngine = bool;
>        isGutenprint = bool;
>  
> +      type = listOf (enum (attrNames packageTypes));

If a package includes let's say `[ firmware /* and */ device-driver]`, how does that work here?
