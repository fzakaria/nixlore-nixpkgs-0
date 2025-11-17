From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox: init at 0.6.2; t-rex: drop
Date: Mon, 17 Nov 2025 16:13:28 +0000
Message-ID: <445739.rc2534697997@nixpkgs.nixlore.dev>
In-Reply-To: <445739.rc2526477028@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev> <445739.rc2526477028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739#discussion_r2534697997
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbox/package.nix b/pkgs/by-name/bb/bbox/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  sqlite,
> +  zstd,
> +}:
> +
> +let
> +  # separate components of bbox
> +  # https://www.bbox.earth/#components
> +  components = [

well the thought process was if someone wanted to deploy bbox components separately you probably don't want all the other components to come along for the ride.

Default usage should be unaffected since `out` gets all components.

Alternatively we ship everything in one output & users who want individual components would create new separate derivations for each copying the relevant binary.
