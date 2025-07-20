From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: move `makeSetupHook` top-level users to `by-name`
Date: Sun, 20 Jul 2025 10:39:27 +0000
Message-ID: <425903.rc2217758309@nixpkgs.nixlore.dev>
In-Reply-To: <425903.patch.0110354675dc@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev> <425903.patch.0110354675dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903#discussion_r2217758309
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/ensure-newer-sources/hook.sh b/pkgs/build-support/setup-hooks/ensure-newer-sources/hook.sh
> @@ -0,0 +1,9 @@
> +postUnpackHooks+=(_ensureNewerSources)
> +_ensureNewerSources() {
> +  local r=$sourceRoot
> +
> +  # Avoid passing option-looking directory to find. The example is diffoscope-269:
> +  #   https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/378
> +  [[ $r == -* ]] && r="./$r"
> +  "@find" "$r" '!' -newermt '@year@-01-01' -exec touch -h -d '@year@-01-02' '{}' '+'

This looks broken: `@find@`?
