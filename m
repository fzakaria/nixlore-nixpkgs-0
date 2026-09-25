From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Fri, 25 Sep 2026 14:30:45 +0000
Message-ID: <519077.rc4105530260@nixpkgs.nixlore.dev>
In-Reply-To: <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r4105530260
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut2004/game.nix b/pkgs/by-name/ut/ut2004/game.nix
> @@ -0,0 +1,172 @@
> [...]
> +    rec {
> +      aarch64-linux = x86_64-linux;
> +      x86_64-linux = fetchurl {
> +        url = "https://github.com/OldUnreal/UT2004Patches/releases/download/${patch-version}/OldUnreal-UT2004Patch3374-Linux-094b94dc.tar.bz2";
> +        hash = "sha256-F56kPIgxv/FHAFhQzTc8DsK3Dc9vhBwhCcFSXvEa1NM=";
> +      };
> +    }
> +    .${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");

Perhaps you could get rid of the `rec` by using the `finalAttrs` inside the `stdenv.mkDerivation`.
