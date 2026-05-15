From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godns: 3.3.6 -> 3.4.1
Date: Fri, 15 May 2026 01:46:51 +0000
Message-ID: <518713.rc3245303672@nixpkgs.nixlore.dev>
In-Reply-To: <518713.patch.4221c287b8a7@nixpkgs.nixlore.dev>
References: <518713@nixpkgs.nixlore.dev> <518713.patch.4221c287b8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518713#discussion_r3245303672
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godns/package.nix b/pkgs/by-name/go/godns/package.nix
> @@ -10,27 +11,45 @@
> [...]
> +
>    npmDeps = fetchNpmDeps {
> -    src = "${finalAttrs.src}/web";
> -    hash = "sha256-OsYBmDawDUCt/+s5kyOPawMA9BWQwJhd7TQNc55rPlc=";
> +    src = stdenv.mkDerivation {
> +      name = "godns-web-src";
> +      src = "${finalAttrs.src}/web";
> +      packageLock = ./package-lock.json;

I think this line is redundant because `installPhase` copies `${finalAttrs.packageLock}` instead of `$packageLock`.
