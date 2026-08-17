From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Mon, 17 Aug 2026 09:50:54 +0000
Message-ID: <428871.rc3795362300@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3790949759@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3790949759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3795362300
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -49,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
>    # https://github.com/madler/zlib/pull/1171
>    patches = [
>      ./export-variable.patch
> +  ]
> +  # https://github.com/madler/zlib/pull/1296
> +  ++ lib.optionals stdenv.hostPlatform.isMinGW [

> if it mangles something in other ways.

Shouldn't happen - the patch modifies a `case` branch of the hand written `configure` script that is not relevant for other systems on Nixpkgs. Also, this is our way of ensuring that upstream can merge this patch without it hurting other platforms.

> if this patch ever sees bitrot

The bitrot argument is the exact argument for _including_ this patch unconditionally in Nixpkgs! If someone in the future will version bump `zlib`, they might not notice the patch doesn't even apply anymore, and should be updated both upstream and locally. Since Nixpkgs users barely compile things for Windows, the chances of bitrot in that sense is stronger then any other kind of bitrot.
