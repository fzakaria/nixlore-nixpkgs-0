From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.05] nixos/immich: add support for VectorChord
Date: Mon, 15 Sep 2025 16:15:29 +0000
Message-ID: <443145.rc2349496526@nixpkgs.nixlore.dev>
In-Reply-To: <443145.rc2348848280@nixpkgs.nixlore.dev>
References: <443145@nixpkgs.nixlore.dev> <443145.rc2348848280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443145#discussion_r2349496526
X-GitHub-Login: Scrumplex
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

> > make enableVectors throw an eval warning in unstable now
> 
> What's the point given the migration happens automatically? The option will be removed eventually and people won't even notice. We could print a warning if `enableVectorchord` is off.

We should inform users of a breaking change and instruct them to clean leftovers of pgvecto-rs.

Throwing an eval warning for when VectorChord is disabled won't really be effective as starting with 25.11 it will be on by default.

---

I honestly don't know how breaking changes like this were handled before. I wish we had a better way of notifying users of manual interventions than assertions and (long) release notes
