From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Wed, 27 Aug 2025 12:14:07 +0000
Message-ID: <436597.rc2303746345@nixpkgs.nixlore.dev>
In-Reply-To: <436597.rc2298473465@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.rc2298473465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2303746345
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/package.nix b/pkgs/by-name/lo/log4brains/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  #
> +  # Not copying the full node_modules yields:
> +  # Error: Cannot find module 'chalk'
> +  #
> +  # The log4brains version in src/ and the default install differ,
> +  # hence remove the copied version and let installPhase handle it.
> +  #
> +  # Setting `yarnKeepDevDeps = true` does not retain all required dependencies.

I did a bit more digging, and it doesn't seem worth to pursue:

0. (I am not very familiar with yarn, and will have a hard time debugging.)
1. It is likely related to workspaces, which are not supported by the yarn toolchain; from [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#javascript-upstream-package-manager):
   > The only tool that supports workspaces (a feature of npm that helps manage sub-directories with different package.json from a single top level package.json) is yarn2nix.
  
   But yarn2nix [has been deprecated according to the same manual](https://nixos.org/manual/nixpkgs/stable/#javascript-yarn2nix).
2. Further `keepYarnDevDeps` is only used by one derivation (`webpack-cli`) in nixpkgs -- theres little demand for it anyways:
```
$ rg yarnKeepDevDeps 
doc/languages-frameworks/javascript.section.md
667:- `yarnKeepDevDeps`: Disables the removal of devDependencies from `node_modules` before installation.

pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
48:        if [ -z "${yarnKeepDevDeps-}" ]; then
60:              echo 'If yarn tried to download additional dependencies above, try setting `yarnKeepDevDeps = true`.'

pkgs/by-name/we/webpack-cli/package.nix
24:  yarnKeepDevDeps = true;
```

If you still think it's worth an issue poke me again; otherwise just mark this as resolved and move on I guess?
