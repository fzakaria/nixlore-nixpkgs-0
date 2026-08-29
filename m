From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 29 Aug 2026 21:17:49 +0000
Message-ID: <556271.rc3887704997@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc3887231167@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc3887231167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3887704997
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -391,6 +393,41 @@ In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `
> [...]
> +`pnpmConfigHook` deletes every file with either name from every output after `fixupPhase`, and once more after `installCheckPhase`, because a check that runs pnpm writes them again.
> +Packages no longer need to delete the files after their own `pnpm prune`.
> +A deletion made before `pnpm prune` is different: pnpm reads `.modules.yaml` to decide how to prune, so those deletions stay in the package.
> +Set `dontPnpmStripInstallState = true;` to keep the state files; `dontPnpmConfigure = true;` also disables this cleanup along with the rest of the hook.
> +
> +A package that starts its program through a `pnpm run` wrapper at runtime, like `misskey`, needs its wrapper adjusted.
> +Since version 11, pnpm checks at startup whether `node_modules` is up to date and reinstalls the dependencies if not.
> +In a built output the check cannot pass, and the attempted reinstall fails against the read-only Nix store.

"Built output" was poor wording. Sentence removed.
