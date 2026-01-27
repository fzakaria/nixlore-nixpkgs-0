From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.19 -> 2.1.20
Date: Tue, 27 Jan 2026 07:20:51 +0000
Message-ID: <484293.rc2730604539@nixpkgs.nixlore.dev>
In-Reply-To: <484293.patch.288945c74e4a@nixpkgs.nixlore.dev>
References: <484293@nixpkgs.nixlore.dev> <484293.patch.288945c74e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484293#discussion_r2730604539
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -15,19 +15,24 @@
> [...]
>  
>    postPatch = ''
>      cp ${./package-lock.json} package-lock.json
> +
> +    # Replace hardcoded `/bin/bash` with `/usr/bin/env bash` for Nix compatibility
> +    # https://github.com/anthropics/claude-code/issues/15195
> +    substituteInPlace cli.js \
> +          --replace-warn '#!/bin/sh' '#!/usr/bin/env sh'

Re-added as per https://github.com/NixOS/nixpkgs/pull/483708#discussion_r2730314215
