From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Sun, 27 Sep 2026 12:05:00 +0000
Message-ID: <519077.rc4115265557@nixpkgs.nixlore.dev>
In-Reply-To: <519077.rc4105530260@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.rc4105530260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r4115265557
X-GitHub-Login: corps-fini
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

For now the attribute set is not necessary, it's now inlined in `src`.
