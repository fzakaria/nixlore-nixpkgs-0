From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Thu, 21 May 2026 09:08:00 +0000
Message-ID: <505244.rc3279962029@nixpkgs.nixlore.dev>
In-Reply-To: <505244.patch.4c33e80d7d40@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev> <505244.patch.4c33e80d7d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#discussion_r3279962029
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -354,9 +318,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    targetLibDir = "lib/gimp/${finalAttrs.passthru.majorVersion}";
> -    targetDataDir = "share/gimp/${finalAttrs.passthru.majorVersion}";
> +    apiVersion = "${
> +      toString (
> +        lib.toInt (lib.versions.major finalAttrs.version)
> +        + (if lib.versions.minor finalAttrs.version == "99" then 1 else 0)
> +      )
> +    }.0";

Should I put this in the let binding up top or is it fine over here? @jtojnar
