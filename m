From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Tue, 17 Feb 2026 14:52:23 +0000
Message-ID: <490062.rc2817460225@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.0f1dc709de61@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.0f1dc709de61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2817460225
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/plugins/default.nix b/pkgs/by-name/re/reaction/plugins/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  callPackage,
> +  rustPlatform,
> +  reaction,
> +}:
> +let
> +  # NOTE: plugins are binaries, so no special integration with the derivation is required
> +  # mkReactionPlugin is meant for only official plugins living in the reaction source tree
> +  mkReactionPlugin =

This is just food for though: we could get fancy with how we're composing plugins (maybe with [lib.extendMkDerivation](https://noogle.dev/f/lib/extendMkDerivation)), but for now this is fine.
