From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Wed, 29 Oct 2025 15:25:38 +0000
Message-ID: <456138.rc2473795842@nixpkgs.nixlore.dev>
In-Reply-To: <456138.patch.f2640ee20800@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.patch.f2640ee20800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2473795842
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -162,5 +162,7 @@ let
>          buildPackages.stdenv.cc;
>    };
>  
> +  pkgs = dfold folder postStage (_: { }) withAllowCustomOverrides;
> +
>  in
> -dfold folder postStage (_: { }) withAllowCustomOverrides
> +pkgs.__splicedPackages

This could use a wall of text (or just a couple sentences) that explains 

1. _Why_ we're returning `__splicedPackages` from this function.
2. _What_ the various values are, vs. `pkgs` directly.
