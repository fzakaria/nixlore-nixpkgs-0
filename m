From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:17:06 +0000
Message-ID: <543682.rc3620888676@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620888676
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -135,30 +156,30 @@ buildNpmPackage (finalAttrs: {
> [...]
>  ```
>  
> -In the default `installPhase` set by `buildNpmPackage`, it uses `npm pack --json --dry-run` to decide what files to install in `$out/lib/node_modules/$name/`, where `$name` is the `name` string defined in the package's `package.json`.
> -Additionally, the `bin` and `man` keys in the source's `package.json` are used to decide what binaries and manpages are supposed to be installed.
> -If these are not defined, `npm pack` may miss some files, and no binaries will be produced.
> +Compute `npmDepsHash` with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps) once `src` is set.
> +
> +In the default `installPhase`, `buildNpmPackage` runs `npm pack --json --dry-run` to select files to install. The output location is `$out/lib/node_modules/$name/`, where `$name` comes from the `name` field in the source's `package.json`. The `bin` and `man` keys in `package.json` decide which binaries and manpages to install. If these keys are missing, `npm pack` skips those files and produces no binaries.

Long sentence
