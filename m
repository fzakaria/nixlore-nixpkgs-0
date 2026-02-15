From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Sun, 15 Feb 2026 01:35:06 +0000
Message-ID: <490383.rc2808249846@nixpkgs.nixlore.dev>
In-Reply-To: <490383.rc2807496789@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev> <490383.rc2807496789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#discussion_r2808249846
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,49 +1,145 @@
> [...]
> +    asar extract "$res_dir/app.asar" "$res_dir/app"
> +
> +    node tools/app-decrypt.js "$res_dir/app/main/.biliapp" "$res_dir/app/main/app.orgi.js"
> +    node tools/js-decode.js "$res_dir/app/main/app.orgi.js" "$res_dir/app/main/app.js"
> +    node tools/bridge-decode.js "$res_dir/app/main/assets/bili-bridge.js" "$res_dir/app/main/assets/bili-bridge.js"
> +
> +    sed -i 's#if (!jy)#if(false\&\&!jy)#' "$res_dir/app/main/app.js"
> +    sed -i 's#// noinspection SuspiciousTypeOfGuard#runtimeOptions.platform="win32";// noinspection SuspiciousTypeOfGuard#' "$res_dir/app/node_modules/electron-updater/out/providerFactory.js"

Could we simply use these script instead of copying them to here? If can't, please leave comments with script url here.
