From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Thu, 17 Jul 2025 23:48:53 +0000
Message-ID: <426211.rc2214509725@nixpkgs.nixlore.dev>
In-Reply-To: <426211.rc2214490592@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev> <426211.rc2214490592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#discussion_r2214509725
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -747,19 +747,17 @@ let
>  
>      let
>        mainProgram = meta.mainProgram or null;
> +      envIsExportable = isAttrs env && !isDerivation env;

Done, thanks!
