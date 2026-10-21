From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ss14-launcher: rename from space-station-14-launcher; fix `__structuredAttrs` typo & `makeWrapperArgs`
Date: Wed, 21 Oct 2026 11:50:12 +0000
Message-ID: <576621.rc4336419708@nixpkgs.nixlore.dev>
In-Reply-To: <576621.rc4333134344@nixpkgs.nixlore.dev>
References: <576621@nixpkgs.nixlore.dev> <576621.rc4333134344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576621#discussion_r4336419708
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2473,6 +2470,7 @@ mapAliases {
>    sourcehut = throw "'sourcehut.*' has been removed due to being broken and unmaintained"; # Added 2025-06-15
>    SP800-90B_EntropyAssessment = throw "'SP800-90B_EntropyAssessment' has been renamed to/replaced by 'sp800-90b-entropyassessment'"; # Converted to throw 2025-10-27
>    space-orbit = throw "'space-orbit' has been removed because it is unmaintained; Debian upstream stopped tracking it in 2011."; # Added 2025-06-08
> +  space-station-14-launcher = ss14; # Added 2026-10-21

I've been somewhat confused here on what to do since the top comment in `aliases.nix` implies that aliases will be turned into warnings and then throws via the script `./maintainers/scripts/remove-old-aliases.py` later, however I don't think there are any guidelines on what to initially start off with.

I think it would make more sense for it to be a `warnAlias` then a immediate throw if it wasn't just going to be a trivial alias like this?
