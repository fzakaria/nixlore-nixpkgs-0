From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Thu, 19 Feb 2026 19:29:16 +0000
Message-ID: <490608.rc2829758539@nixpkgs.nixlore.dev>
In-Reply-To: <490608.patch.b56433bafc08@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev> <490608.patch.b56433bafc08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#discussion_r2829758539
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -72,21 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  # and giving nothing builds both.
> -  # So we have 3 possible ways to build both:
> -  # `--static --shared`, `--shared` and giving nothing.
> -  # Of these, we choose `--static --shared`, for clarity and simpler
> -  # conditions.
> -  ++ lib.optional static "--static"
> +  # See comment near splitStaticOutput argument
>    ++ lib.optional shared "--shared";

shared is actually the default, so this flag should be negated

```suggestion
  ++ lib.optional (!shared) "--disable-shared";
```
