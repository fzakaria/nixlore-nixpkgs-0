From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:06:14 +0000
Message-ID: <543682.rc3620821597@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620821597
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -2,65 +2,91 @@
> [...]
> +| `package-lock.json` | [`importNpmLock`](#javascript-buildNpmPackage-importNpmLock) | Reuse the integrity hashes in `package-lock.json` instead of computing a separate `npmDepsHash`. Also enables a `nix-shell` workflow with a pre-built `node_modules`. |
> +| `pnpm-lock.yaml` | [`pnpmConfigHook`](#javascript-pnpm) with `fetchPnpmDeps` | Any pnpm project. Pin a major version such as `pnpm_10` or `pnpm_11`. |
> +| `yarn.lock` starting with `# yarn lockfile v1` | [`yarnConfigHook`](#javascript-yarn-v1) with `fetchYarnDeps` | Yarn Classic (v1) projects. |
> +| `yarn.lock` starting with `__metadata:` | [`yarn-berry_4.yarnBerryConfigHook`](#javascript-yarn-v3-v4) with `fetchYarnBerryDeps` | Yarn Berry v3 or v4 projects. |
> +| any | [Tools outside Nixpkgs](#javascript-outside-nixpkgs) | Packaging outside Nixpkgs only. These tools require [Import From Derivation](#ssec-import-from-derivation), which Nixpkgs does not allow. |
> 
> -### Try to use the same node version used upstream {#javascript-upstream-node-version}
> +Match upstream's package manager. Switching tools ships a different `node_modules`, forces you to commit a converted lock file, and hides bugs. Only switch when the matching Nix helper has a known bug or the upstream lock file references a package that has been pulled from the registry; see [general principles](#javascript-general-principles).


The package manager is orthogonal to the node version
