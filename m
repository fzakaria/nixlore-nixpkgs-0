From: "jjacke13" <jjacke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holesail: init at 1.10.1
Date: Tue, 21 Apr 2026 20:06:35 +0000
Message-ID: <432474.rc3120032322@nixpkgs.nixlore.dev>
In-Reply-To: <432474.rc3117877102@nixpkgs.nixlore.dev>
References: <432474@nixpkgs.nixlore.dev> <432474.rc3117877102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432474#discussion_r3120032322
X-GitHub-Login: jjacke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holesail/package.nix b/pkgs/by-name/ho/holesail/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  npmDepsHash = "sha256-WRgC0IH/1Tuw69HQ7Nyf07lAI6SjOpYkIkux9vj8gLw=";
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  dontNpmBuild = true;
> +

`buildNpmPackage` currently doesn't support `__structuredAttrs`. The issue is that `npmDeps` and `npmBuildScript` are set as top-level derivation attributes ([here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/node/build-npm-package/default.nix#L91)), so with structured attrs they end up in `NIX_ATTRS_SH_FILE` as bash variables but aren't exported — meaning the `prefetch-npm-deps` Rust tool can't see them via `env::var_os()` and panics.

The fix would be in `build-npm-package/default.nix`:
1. Add `excludeDrvArgNames = [ "npmDeps" "npmBuildScript" ];` to avoid conflicts
2. Move `inherit npmDeps npmBuildScript;` into the `env` attrset

I have this working locally — happy to include it as a separate commit in this PR, or as a prerequisite PR if preferred. Though I might be missing something here — let me know if you're aware of a simpler way to handle this!
