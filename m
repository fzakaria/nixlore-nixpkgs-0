From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Fri, 19 Sep 2025 16:59:15 +0000
Message-ID: <444217.rc2363658089@nixpkgs.nixlore.dev>
In-Reply-To: <444217.rc2363386410@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.rc2363386410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2363658089
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +  postHook = ''
> +    withoutHooks() {
> +      originalRunHook="$(declare -f runHook)"
> +      runHook() { :; }
> +      "$1"
> +      eval "$originalRunHook"
> +    }
> +  '';

The thing is that both `cargoBuildHook` and `npmBuildHook` calls `preBuild` and `postBuild`.
