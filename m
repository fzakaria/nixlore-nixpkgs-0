From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 19:12:26 +0000
Message-ID: <507754.rc3183879612@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3183879612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,270 @@
> [...]
> +    # - And avoid the auto-updater
> +    patch_json "src-tauri/tauri.conf.json" '
> +      del(.build.beforeBuildCommand) |
> +      .bundle.createUpdaterArtifacts = false |
> +      .bundle.macOS += { signingIdentity: null, hardenedRuntime: false }
> +    '
> +
> +    # Avoid letting tauri try to install deps

Just out of curiosity what deps does it try to install?
