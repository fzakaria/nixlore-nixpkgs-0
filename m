From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Tue, 09 Jun 2026 23:21:06 +0000
Message-ID: <529948.rc3384449068@nixpkgs.nixlore.dev>
In-Reply-To: <529948.rc3384290542@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.rc3384290542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3384449068
X-GitHub-Login: ethancedwards8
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

on that note, you probably also want to add `dontConfigure = true;`
