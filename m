From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: 1.1.0 -> 1.1.1
Date: Thu, 12 Mar 2026 11:11:40 +0000
Message-ID: <498883.rc2923890779@nixpkgs.nixlore.dev>
In-Reply-To: <498883.rc2918571925@nixpkgs.nixlore.dev>
References: <498883@nixpkgs.nixlore.dev> <498883.rc2918571925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498883#discussion_r2923890779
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

> In fact, you might want to add something that fails the test when the vectorchord version advances too far beyond the "previous version" tested here?

This unfortunately doesn't seem possible because upstream doesn't increment the schema version value in stable intervals. In 0.5.3, the version was `11`, in 1.0.0 it was `1000` and now in 1.1.0/1.1.1 it is `1001`.
