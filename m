From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: add support for __structuredAttrs = true
Date: Sun, 07 Jun 2026 18:42:12 +0000
Message-ID: <528517.rc3369890556@nixpkgs.nixlore.dev>
In-Reply-To: <528517.rc3369184704@nixpkgs.nixlore.dev>
References: <528517@nixpkgs.nixlore.dev> <528517.rc3369184704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528517#discussion_r3369890556
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/pnpm/pnpm-workspaces/default.nix b/pkgs/test/pnpm/pnpm-workspaces/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  mkTest =
> +    { structuredAttrs }:
> +    stdenv.mkDerivation (finalAttrs: {
> +      name = "pnpm-workspaces-${if structuredAttrs then "structured" else "legacy"}";
> +
> +      src = ./src;
> +
> +      pnpmDeps = fetchPnpmDeps {

Fixed!
