From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Thu, 07 May 2026 10:44:57 +0000
Message-ID: <517626.rc3200813584@nixpkgs.nixlore.dev>
In-Reply-To: <517626.rc3200770458@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.rc3200770458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3200813584
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "aarch64-darwin" = {
> +      url = "https://registry.npmjs.org/hunkdiff-darwin-arm64/-/hunkdiff-darwin-arm64-${version}.tgz";
> +      hash = "sha256-LW+wOmh32a86zulfoTAe2BZgE5MnOC2F6SRrLn/rKLw=";
> +    };
> +  };
> +
> +  src = fetchzip {
> +    inherit (sources.${stdenv.hostPlatform.system}) url hash;

the project uses Bun as its build tool and runtime, and nixpkgs has no `buildBunPackage` equivalent afaik. The `buildNpmPackage` approach failed because there's no real `package-lock.json` upstream, only a `bun.lock`.

The npm package is the official distribution artifact so I went with this approach as it has fewer moving pieces. If you push back on this, I think I need more help getting this merged.
