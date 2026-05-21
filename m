From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wealthfolio-server: init at 3.5.2, nixos/wealthfolio: init
Date: Thu, 21 May 2026 01:53:16 +0000
Message-ID: <522410.rc3278154743@nixpkgs.nixlore.dev>
In-Reply-To: <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
References: <522410@nixpkgs.nixlore.dev> <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522410#discussion_r3278154743
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  finalAttrs:
> +  let
> +    frontendPname = "wealthfolio-frontend";
> +
> +    frontend = stdenv.mkDerivation {
> +      pname = frontendPname;
> +      inherit (finalAttrs) version src;
> +

```suggestion

      __structuredAttrs = true;
      strictDeps = true;

```

This isn't a top-level attr, so it's not strictly required to set these, but it'd be nice to do so either way IMO
