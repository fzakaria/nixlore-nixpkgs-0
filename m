From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 23:21:37 +0000
Message-ID: <513858.rc3214032104@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3214027906@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3214027906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3214032104
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -775,35 +775,45 @@ let
> [...]
> +              !attrs ? outputs
> +              && !attrs ? outputChecks
> +              && (attrsOutputChecks == { } || attrsOutputChecksFiltered == { })
> +            then
> +              {
> +                out = { };
> +                ${if separateDebugInfo' then "debug" else null} = { };
> +              }

Yeah, I was thinking about doing that. Let me try it.
