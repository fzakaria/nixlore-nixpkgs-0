From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:10:54 +0000
Message-ID: <543682.rc3620850501@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620850501
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -2,65 +2,91 @@
> [...]
> 
> -Exceptions to this rule are:
> +Switching to a different package manager forces you to commit a converted lock file, does not scale in Nixpkgs, and produces a different `node_modules`. Switch only in these cases:
> 
> -- When you encounter one of the bugs from a Nix tool. In each of the tool-specific instructions, known problems will be detailed. If you have a problem with a particular tool, then it's best to try another tool, even if this means you will have to re-create a lock file and commit it to Nixpkgs.
> -- Some lock files contain particular version of a package that has been pulled off npm for some reason. In that case, you can recreate upstream lock (by removing the original and `npm install`, `yarn`, ...) and commit this to nixpkgs.
> +- The matching Nix helper has a known bug documented in the tool-specific section.
> +- The upstream lock file references a package that has been pulled from the registry. Regenerate the lock file with `npm install`, `yarn`, or `pnpm install` and commit the regenerated file.

This is not really what the previous sentence wanted to say. 

It's more like "If there is this problem... regenerate the lockfile"
