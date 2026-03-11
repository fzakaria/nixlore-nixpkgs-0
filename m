From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: 1.1.0 -> 1.1.1
Date: Wed, 11 Mar 2026 14:28:15 +0000
Message-ID: <498883.rc2918742353@nixpkgs.nixlore.dev>
In-Reply-To: <498883.rc2918571925@nixpkgs.nixlore.dev>
References: <498883@nixpkgs.nixlore.dev> <498883.rc2918571925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498883#discussion_r2918742353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immich-vectorchord-reindex.nix b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
> @@ -22,6 +22,7 @@
>          # pin vectorchord to an older version simulate version bump
>          (ps.vectorchord.overrideAttrs (prevAttrs': rec {
>            version = "0.5.2";
> +          cargo-pgrx = pkgs.cargo-pgrx_0_16_0;

I think it's very much fine to require updating this, it is a very special override: When you upgrade vectorchord's version, you will need to check whether to bump the "one version back" case in here as well. In fact, you might want to add something that fails the test when the vectorchord version advances too far beyond the "previous version" tested here?

I'd not make the existing interface to `vectorchord` worse by providing `cargo-pgrx'`.
