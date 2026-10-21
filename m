From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rPackages: update CRAN and BioC, add license metadata
Date: Wed, 21 Oct 2026 18:55:15 +0000
Message-ID: <576371.rc4340720418@nixpkgs.nixlore.dev>
In-Reply-To: <576371.patch.394454a342b3@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev> <576371.patch.394454a342b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371#discussion_r4340720418
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2884,9 +2884,12 @@ let
>      });
>  
>      s2 = old.s2.overrideAttrs (attrs: {
> +      env.S2_FORCE_BUNDLED_ABSEIL = "false";

This should probably be using `env = (attrs.env or { }) // { ... };`
