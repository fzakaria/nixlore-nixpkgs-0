From: "filiptronicek" <filiptronicek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Sun, 14 Jun 2026 21:36:15 +0000
Message-ID: <529948.rc3410296444@nixpkgs.nixlore.dev>
In-Reply-To: <529948.rc3384290542@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.rc3384290542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3410296444
X-GitHub-Login: filiptronicek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  src = fetchurl {
> +    url = "https://releases.gitpod.io/cli/releases/${finalAttrs.version}/gitpod-${platform}";
> +    hash = hashes.${stdenv.hostPlatform.system};
> +  };
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontStrip = true;

Seems like the checks still work as expected even with stripping enabled, so enabled that along with `dontConfigure` in d482d77c9ed0d94898979f68fc341a003a36948e.
