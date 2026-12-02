From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Wed, 02 Dec 2026 20:46:08 +0000
Message-ID: <585467.rc4775800260@nixpkgs.nixlore.dev>
In-Reply-To: <585467.rc4718457287@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.rc4718457287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4775800260
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -12,8 +12,10 @@
> [...]
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = "scowl";
> -  version = "2020.12.07";
> +  pname = "esdb";
> +  version = "2026.02.25";
> +  __structuredAttrs = true;
> +  strictDeps = true;

They only affect the current derivation directly, but they do change the derivation, and that can have unexpected knock-on effects. In particular, if someone has an override that changes something about how the derivation is built, that's reasonably likely to be broken by this change, while I've seen packaging problems caused by downstream packages having relied on dependencies that were accidentally passed through until `strictDeps` was added.

I think all those problems are very unlikely here, so I don't think it's at all critical.
