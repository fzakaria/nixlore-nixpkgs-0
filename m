From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix hardcoded `/bin/bash` shebangs
Date: Sat, 10 Jan 2026 19:41:23 +0000
Message-ID: <478569.rc2678927804@nixpkgs.nixlore.dev>
In-Reply-To: <478569.rc2678680587@nixpkgs.nixlore.dev>
References: <478569@nixpkgs.nixlore.dev> <478569.rc2678680587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478569#discussion_r2678927804
X-GitHub-Login: malob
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

The `#!/bin/bash` shebangs aren't the shebang of `cli.js` itself (which is indeed Node.js), they're embedded shell script templates inside `cli.js` that get written to disk at runtime.

One of these is the Chrome native host script at `~/.claude/chrome/chrome-native-host`, which is generated as part of Claude Code's Google Chrome integration.

You can see the embedded shebangs in the upstream source with:

```bash
npm pack @anthropic-ai/claude-code --pack-destination /tmp 2>/dev/null && \
  tar -xzf /tmp/anthropic-ai-claude-code-*.tgz -C /tmp && \
  cat /tmp/package/cli.js | tr ',' '\n' | grep -A1 '#!/bin/bash'
```

Which outputs:

```
"claude");if(!xA().existsSync(A)){let Q=`#!/bin/bash
exec "${bs}/node_modules/.bin/claude" "$@"`;bB(A
--
`:`#!/bin/bash
# Chrome native host wrapper script
```
