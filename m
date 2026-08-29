From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 29 Aug 2026 21:17:47 +0000
Message-ID: <556271.rc3887704928@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc3887370942@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc3887370942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3887704928
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -391,6 +393,41 @@ In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `
> [...]
> +  "prunedAt": "Fri, 10 Jul 2026 13:19:13 GMT",
> +  "storeDir": "/build/tmp.U0hlwviO2V/v10",
> +```
> +
> +`pnpmConfigHook` deletes every file with either name from every output after `fixupPhase`, and once more after `installCheckPhase`, because a check that runs pnpm writes them again.
> +Packages no longer need to delete the files after their own `pnpm prune`.
> +A deletion made before `pnpm prune` is different: pnpm reads `.modules.yaml` to decide how to prune, so those deletions stay in the package.
> +Set `dontPnpmStripInstallState = true;` to keep the state files; `dontPnpmConfigure = true;` also disables this cleanup along with the rest of the hook.

Taken with minor edits: widened parenthetical to mention the path impurity too and the prune sentence dropped (the cleanup applies whether or not a package prunes). The pre-prune note is now a comment in the hook.
