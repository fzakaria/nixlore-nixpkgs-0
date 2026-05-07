From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.0.0
Date: Thu, 07 May 2026 06:53:31 +0000
Message-ID: <517564.rc3199449295@nixpkgs.nixlore.dev>
In-Reply-To: <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
References: <517564@nixpkgs.nixlore.dev> <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517564#discussion_r3199449295
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      description
> +      homepage
> +      changelog
> +      license
> +      maintainers
> +      mainProgram
> +      platforms
> +      ;

`meta.platforms` is inherited from `sjmcl-unwrapped` (currently includes Darwin), but this wrapper unconditionally depends on several Linux-specific libraries/tools and uses wrapGAppsHook3/addDriverRunpath logic intended for Linux. Please restrict `meta.platforms` here to Linux (or make the wrapper fully Darwin-compatible) to avoid advertising unsupported platforms.
