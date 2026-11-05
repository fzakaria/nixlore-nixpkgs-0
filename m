From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Thu, 05 Nov 2026 13:22:14 +0000
Message-ID: <556271.rc4480948552@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc4106503265@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc4106503265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r4480948552
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -389,7 +391,34 @@ In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `
> [...]
>  
> -If needed, set `dontPnpmConfigure = true;` to fully disable `pnpmConfigHook` without removing it from inputs manually.
> +If you need to disable `pnpmConfigHook`, set `dontPnpmConfigure = true;`.
> +
> +By default, `pnpmConfigHook` deletes all instances of `.modules.yaml` and `.pnpm-workspace-state-v1.json` (these contain a build timestamp and path, either of which prevents a reproducible build).
> +
> +You can set `dontPnpmStripInstallState = true;` to keep the state files.
> +

Done.
