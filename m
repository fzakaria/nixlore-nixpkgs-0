From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.05] nixos/immich: add support for VectorChord
Date: Mon, 15 Sep 2025 16:05:14 +0000
Message-ID: <443145.rc2349473236@nixpkgs.nixlore.dev>
In-Reply-To: <443145.rc2348848280@nixpkgs.nixlore.dev>
References: <443145@nixpkgs.nixlore.dev> <443145.rc2348848280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443145#discussion_r2349473236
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

I think it should be off by default to not cause a backwards-incompatible state change in Immich.

I think we should keep this option enabled in unstable and make enableVectors throw an eval warning in unstable now. Once people upgrade to 25.11 they will be seeing the eval warning and be encouraged to migrate. Then we can completely remove this option in 26.05.
