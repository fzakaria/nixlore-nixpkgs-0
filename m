From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blast: 2.14.1 -> 2.17.0
Date: Tue, 03 Feb 2026 13:20:23 +0000
Message-ID: <484505.rc2759055500@nixpkgs.nixlore.dev>
In-Reply-To: <484505.r3745220565@nixpkgs.nixlore.dev>
References: <484505@nixpkgs.nixlore.dev> <484505.r3745220565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484505#discussion_r2759055500
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcgipp/package.nix b/pkgs/by-name/fa/fastcgipp/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  curl,
> +  postgresql,
> +  withPostgresql ? false,

Since there's exactly one dependant on this library, and it doesn't use the PostgreSQL support, this feels like dead code that will be prone to rot in the future. Either keep it enabled for all builds or remove the option entirely.
