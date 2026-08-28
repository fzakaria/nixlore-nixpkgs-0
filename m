From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Fri, 28 Aug 2026 19:32:49 +0000
Message-ID: <556271.rc3883478134@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3883478134
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -391,6 +391,15 @@ In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `
>  
>  If needed, set `dontPnpmConfigure = true;` to fully disable `pnpmConfigHook` without removing it from inputs manually.
>  
> +`pnpmConfigHook` also strips pnpm's install state — any file named `.modules.yaml` or `.pnpm-workspace-state-v1.json`, at any depth in any output, since a package can install `node_modules` as the output root — after `fixupPhase` and again after `installCheckPhase`.
> +Those files describe a mutable `node_modules` and embed the per-build pnpm store path and a wall-clock timestamp, so leaving them in an output makes it unreproducible.
> +Packages no longer need to delete them after their own `pnpm prune`.
> +A deletion before `pnpm prune` still matters, since pnpm reads `.modules.yaml` to decide how to prune.
> +Set `dontPnpmStripInstallState = true;` to keep them, or `dontPnpmConfigure = true;`, which disables this along with the rest of the hook.

This is written like a set of LLM instructions, namely a disconnected list of bullet point. This needs to be rewritten for people.

Code examples are critical here.
