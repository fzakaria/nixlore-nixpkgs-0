From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: fix passthru
Date: Thu, 18 Jun 2026 12:58:49 +0000
Message-ID: <532870.rc3435934732@nixpkgs.nixlore.dev>
In-Reply-To: <532870.patch.ff3c08584919@nixpkgs.nixlore.dev>
References: <532870@nixpkgs.nixlore.dev> <532870.patch.ff3c08584919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532870#discussion_r3435934732
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -54,7 +54,7 @@ let
>        '' allRuntimeInputs;
>    };
>  in
> -treefmtWithConfig.overrideAttrs {
> +treefmtWithConfig.overrideAttrs (o: {

Nit: `prevAttrs` is the most canonical name here, but `old` and `prev` are also common. I personally tend to avoid single-letter variables except in very small-scoped, well-defined, and obvious scenarios.

I'd personally lean `prevAttrs` as it allows for any future use of `finalAttrs: prevAttrs:`
