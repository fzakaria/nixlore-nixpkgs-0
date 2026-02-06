From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Fri, 06 Feb 2026 23:51:43 +0000
Message-ID: <487711.rc2776465153@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2776465153
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,122 @@
> [...]
> +  # Electron running on the host machine
> +  buildInputs = [
> +    electron.electronWrapHook
> +  ];
> +
> +  env = {
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +    npm_config_nodedir = electron.headers;

Pretty important to note: `npmConfigHook` has `export npm_config_nodedir=@node_headers@` in it, which would override `env.npm_config_nodedir`, so packages using the npm hooks usually add `--ignore-scripts` to `npmRebuildFlags` and then run `export npm_config_nodedir=${electron.headers}`, then rebuild manually or leave it to electron-builder to maybe do the rebuild.

However, an important thing to note is that `npm_config_*` will stop working in future nodejs versions (where `*` is a non-standard config value, eg. `nodedir`).
This probably means node-gyp will introduce a new env-var we can override.
