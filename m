From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts: add coverage script
Date: Mon, 15 Jun 2026 21:25:52 +0000
Message-ID: <530162.rc3416667268@nixpkgs.nixlore.dev>
In-Reply-To: <530162.patch.eb628a93bf3b@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev> <530162.patch.eb628a93bf3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162#discussion_r3416667268
X-GitHub-Login: SandaruKasa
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

```suggestion
      ${if lib.hasAttrByPath ["gitRepoUrl", "tag"] then "gittag" else null} = package.src.tag != null;
```
or something like that?

Same goes for `pyproject` stuff below.

Unless this is for perf. Then probably warrants a comment saying that this is for perf.
