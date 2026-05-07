From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Thu, 07 May 2026 19:49:43 +0000
Message-ID: <517626.rc3204284816@nixpkgs.nixlore.dev>
In-Reply-To: <517626.rc3200770458@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.rc3200770458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3204284816
X-GitHub-Login: m4r1vs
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

yeah, I think this would be hard. I've created a PR to the Hunk repo so it can be used as a flake input until official bun packaging support lands in nixpkgs. Maybe a workaround could be adding package-lock.json to Hunk upstream? However, I'm not sure if that works side-by-side with `bun.lock`.

references:
- https://github.com/NixOS/nixpkgs/pull/376299
- https://www.reddit.com/r/NixOS/comments/1sqr6m4/building_a_bun_program_for_nixpkgs/
