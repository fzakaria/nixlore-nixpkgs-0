From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Sun, 17 May 2026 18:31:49 +0000
Message-ID: <505244.rc3255276880@nixpkgs.nixlore.dev>
In-Reply-To: <505244.patch.4c33e80d7d40@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev> <505244.patch.4c33e80d7d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#discussion_r3255276880
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -354,8 +318,8 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru = {
>      # The declarations for `gimp-with-plugins` wrapper,
>      # used for determining plug-in installation paths
> -    majorVersion = "${lib.versions.major finalAttrs.version}.0";
> -    targetLibDir = "lib/gimp/${finalAttrs.passthru.majorVersion}";
> +    majorVersion = "${lib.versions.major finalAttrs.version}.2";
> +    targetLibDir = "lib/gimp/${lib.versions.major finalAttrs.version}.0";

This seems weird: presumably the major version of GIMP is 3? (Granted, it was like that before...)
