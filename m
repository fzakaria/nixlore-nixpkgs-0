From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.05] nixos/immich: add support for VectorChord
Date: Mon, 15 Sep 2025 16:10:07 +0000
Message-ID: <443145.rc2349484297@nixpkgs.nixlore.dev>
In-Reply-To: <443145.rc2348848280@nixpkgs.nixlore.dev>
References: <443145@nixpkgs.nixlore.dev> <443145.rc2348848280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443145#discussion_r2349484297
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -182,6 +182,17 @@ in
>          // {
>            default = true;
>          };
> +      enableVectorChord =
> +        mkEnableOption "the new VectorChord extension for full-text search in Postgres"
> +        // {
> +          default = true;

@Scrumplex See this discussion: https://github.com/NixOS/nixpkgs/pull/428568/files#r2265456340

We will have to remove this option (or rather, `enableVectors`) at the start of the 25.11 cycle, and migration needs to be done ideally before moving to 25.11.

I agree that this is a one way change and probably should be handled with more care, since a rollback might break Immich (not sure how that is handled upstream).
Perhaps leave it off and add an eval warning? Not really sure what the best way to handle this is, given the upstream's scheduling on removing pgvecto.rs support.
