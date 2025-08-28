From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Thu, 28 Aug 2025 12:28:35 +0000
Message-ID: <431756.rc2307263365@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2294113370@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2294113370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2307263365
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -521,9 +573,9 @@ let
>              # indeed more finely than Nix knows or cares about. The `system`
>              # attribute of `buildPlatform` matches Nix's degree of specificity.
>              # exactly.
> -            inherit (stdenv.buildPlatform) system;
> +            system = buildPlatformSystem;

In fact, here: https://github.com/NixOS/nix/blob/218cd6c16c0981cc32a45e3a15be1d3c1a68eb85/src/libexpr/parser.y#L419-L422 the parser essentially replaces `inherit (x) y;` with `x = x.y;` and then in https://github.com/NixOS/nix/blob/218cd6c16c0981cc32a45e3a15be1d3c1a68eb85/src/libexpr/eval.cc#L1237-L1242 we allocate additional env (I don't quite understand, why) if there is any `inherit (x) y` attrs and then we do necessary binding at eval time. It means that my removing all "inherit from" attrs from this attrset we *save* one env allocation per call.
