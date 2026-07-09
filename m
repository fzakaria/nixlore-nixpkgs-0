From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:45:15 +0000
Message-ID: <539853.rc3555273369@nixpkgs.nixlore.dev>
In-Reply-To: <539853.rc3555152797@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.rc3555152797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555273369
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1735,6 +1735,7 @@ mapAliases {
>    openjfx23 = throw "OpenJFX 23 was removed as it has reached its end of life"; # Added 2025-11-04
>    openjfx24 = throw "OpenJFX 24 was removed as it has reached its end of life"; # Added 2025-10-04
>    openmodelica = throw "'openmodelica' has been removed as it was unmaintained in nixpkgs and depends on insecure&unmtaintained qtwebkit"; # Added 2026-04-26
> +  openmpCheckPhaseHook = checkPhaseThreadLimitHook; # Added 2026-07-09

We'll need a manual backport again anyways. I'll add a `warnAlias` for 26.11 (it will have been in unstable for one staging cycle), but for 26.05 we can remove this.
