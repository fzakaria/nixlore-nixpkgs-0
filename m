From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix hardcoded `/bin/bash` shebangs
Date: Sat, 10 Jan 2026 19:46:44 +0000
Message-ID: <478569.rc2678931007@nixpkgs.nixlore.dev>
In-Reply-To: <478569.rc2678652736@nixpkgs.nixlore.dev>
References: <478569@nixpkgs.nixlore.dev> <478569.rc2678652736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478569#discussion_r2678931007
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

Good call. Updated.
