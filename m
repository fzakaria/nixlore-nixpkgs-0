From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 12:46:43 +0000
Message-ID: <507754.rc3181617024@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3181617024
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +
> +  cargoRoot = "src-tauri";
> +  cargoHash = "sha256-mvOThNqfE24iMkVBM2zYexJkQxpMMgE4PPNXKy39hSg=";
> +
> +  postPatch = ''
> +    patch_json() {
> +      local file=$1 filter=$2
> +      ${jq}/bin/jq "$filter" "$file" > "$file.tmp" && mv "$file.tmp" "$file"

If you put `jq` in `nativeInstallInputs`, you can use it as is. FYI, this is wrong since the `hostPlatform`'s (and not the `buildPlatform`'s) `jq` is being used here (this would not work in a cross compilation scenario.
