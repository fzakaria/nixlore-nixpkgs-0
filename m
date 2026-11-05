From: "Profiidev" <Profiidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbx-desktop: init at 0.6.14
Date: Thu, 05 Nov 2026 08:51:53 +0000
Message-ID: <564128.rc4478372402@nixpkgs.nixlore.dev>
In-Reply-To: <564128.rc4434040431@nixpkgs.nixlore.dev>
References: <564128@nixpkgs.nixlore.dev> <564128.rc4434040431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564128#discussion_r4478372402
X-GitHub-Login: Profiidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbx-desktop/package.nix b/pkgs/by-name/db/dbx-desktop/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  # updater artifacts need TAURI_SIGNING_PRIVATE_KEY
> +  postPatch = ''
> +    substituteInPlace src-tauri/tauri.conf.json \
> +      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
> +
> +    substituteInPlace crates/dbx-core/src/jdbc.rs \
> +      --replace-fail '#!/usr/bin/env sh' '#!/bin/sh'

I hope it is good now. They added a lot of python scripts for testing that could not be patched by patchShebangs
