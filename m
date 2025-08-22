From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 15:58:07 +0000
Message-ID: <431756.rc2294113370@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2294113370
X-GitHub-Login: philiptaron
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

```suggestion
            inherit (buildPlatform) system;
```

My mental model of how Nix holds references says that this `inherit` both matches the comment and is at least as good as the extraction into the let block, possibly better.
