From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptvnator: init at 0.22.0
Date: Wed, 05 Aug 2026 16:22:24 +0000
Message-ID: <540929.rc3722240097@nixpkgs.nixlore.dev>
In-Reply-To: <540929.patch.e6f4ac0c31ba@nixpkgs.nixlore.dev>
References: <540929@nixpkgs.nixlore.dev> <540929.patch.e6f4ac0c31ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540929#discussion_r3722240097
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  jq,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "iptvnator";
> +  version = "0.22.0";
> +
> +  electron = electron_41;

It is a good practice to put `version` and `src` closer to each other without attributes between them, so that hashes of both `src` and vendored deps (`pnpmDeps` in this case), will be found in a single diff hunk.
