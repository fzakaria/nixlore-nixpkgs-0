From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts: add coverage script
Date: Tue, 16 Jun 2026 06:59:37 +0000
Message-ID: <530162.rc3418718946@nixpkgs.nixlore.dev>
In-Reply-To: <530162.rc3416667268@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev> <530162.rc3416667268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162#discussion_r3418718946
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/coverage.nix b/maintainers/scripts/coverage.nix
> @@ -0,0 +1,314 @@
> [...]
> +      pname = lib.getName package;
> +      version = lib.getVersion package;
> +      outputs = package.outputs;
> +      strictDeps = package.strictDeps;
> +      __structuredAttrs = package.__structuredAttrs;
> +      # https://github.com/NixOS/nixpkgs/issues/325892
> +      srihash = !(lib.hasInfix ":" package.src.hash);
> +      ${if package.src ? gitRepoUrl && package.src.gitRepoUrl ? tag then "gittag" else null} = package.src.tag != null;

ended up doing a simpler fix
