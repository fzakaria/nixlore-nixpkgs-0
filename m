From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix hardcoded `/bin/bash` shebangs
Date: Sun, 11 Jan 2026 02:45:55 +0000
Message-ID: <478569.rc2679171680@nixpkgs.nixlore.dev>
In-Reply-To: <478569.rc2678680587@nixpkgs.nixlore.dev>
References: <478569@nixpkgs.nixlore.dev> <478569.rc2678680587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478569#discussion_r2679171680
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -22,6 +22,11 @@ buildNpmPackage (finalAttrs: {
>  
>    postPatch = ''
>      cp ${./package-lock.json} package-lock.json
> +
> +    # Replace hardcoded /bin/bash with /usr/bin/env bash for Nix compatibility
> +    # https://github.com/anthropics/claude-code/issues/15195
> +    substituteInPlace cli.js \
> +      --replace-warn '#!/bin/bash' '#!/usr/bin/env bash'

> One of these is the Chrome native host script at `~/.claude/chrome/chrome-native-host`, which is generated as part of Claude Code's Google Chrome integration.

If that's the case please use `#!/usr/bin/env bash`. Sorry.
