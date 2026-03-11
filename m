From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: 1.1.0 -> 1.1.1
Date: Wed, 11 Mar 2026 14:02:06 +0000
Message-ID: <498883.rc2918571925@nixpkgs.nixlore.dev>
In-Reply-To: <498883.patch.417e6ca955be@nixpkgs.nixlore.dev>
References: <498883@nixpkgs.nixlore.dev> <498883.patch.417e6ca955be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498883#discussion_r2918571925
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immich-vectorchord-reindex.nix b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
> @@ -22,6 +22,7 @@
>          # pin vectorchord to an older version simulate version bump
>          (ps.vectorchord.overrideAttrs (prevAttrs': rec {
>            version = "0.5.2";
> +          cargo-pgrx = pkgs.cargo-pgrx_0_16_0;

This PR currently breaks this test because this override doesn't work.

@wolfgangwalther Any idea how to fix this? I think we might need to change `buildPgrxExtension` to use `cargo-pgrx` from `finalAttrs`
