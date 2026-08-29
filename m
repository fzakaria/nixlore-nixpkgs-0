From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 29 Aug 2026 18:46:31 +0000
Message-ID: <556271.rc3887370942@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3887370942
X-GitHub-Login: sarahec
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

```suggestion
By default, `pnpmConfigHook` deletes all instances of`.modules.yaml` and `.pmpm-workspace-date-v1.json` (these contain a build-time timestamp that prevents a reproducible build.) 

Packages no longer need to delete these files if calling  `pnpm prune`.

You can set `dontPnpmStripInstallState = true;` if you need to keep the state files.
```

This belongs as a comment in `pnpmConfigHook`:

> A deletion made before `pnpm prune` is different: pnpm reads `.modules.yaml` to decide how to prune, so those deletions stay in the package.
