From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.11.1 -> 3.12.0; haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1; haskellPackages.botan-bindings: 0.2.0.0 -> 0.3.0.0
Date: Thu, 14 May 2026 23:13:12 +0000
Message-ID: <518140.rc3244833312@nixpkgs.nixlore.dev>
In-Reply-To: <518140.patch.6458bafb729f@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev> <518140.patch.6458bafb729f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140#discussion_r3244833312
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3351,6 +3351,22 @@ with haskellLib;
>    stripe-concepts = doJailbreak super.stripe-concepts;
>    stripe-signature = doJailbreak super.stripe-signature;
>    stripe-wreq = doJailbreak super.stripe-wreq;
> +
> +  # 2026-05-10: Remove again, when hackage bump is recent enough
> +  botan-low = warnAfterVersion "0.2.0.1" (
> +    overrideCabal {

Also make sure to set `revision = null; editedCabalFile = null;` when altering the version to prevent references to nonexistent revisions.
