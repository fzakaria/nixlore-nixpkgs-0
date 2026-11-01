From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbx-desktop: init at 0.6.14
Date: Sun, 01 Nov 2026 01:46:36 +0000
Message-ID: <564128.rc4434040431@nixpkgs.nixlore.dev>
In-Reply-To: <564128.patch.14ee1174b38c@nixpkgs.nixlore.dev>
References: <564128@nixpkgs.nixlore.dev> <564128.patch.14ee1174b38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564128#discussion_r4434040431
X-GitHub-Login: Stzx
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

There are several hard-coded values in the source code, which need to be handled using tools such as patchShebangsAuto or patchShebangs.
