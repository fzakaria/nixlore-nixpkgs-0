From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: 1.2.1 -> 2.0.0
Date: Tue, 09 Jun 2026 10:34:52 +0000
Message-ID: <529863.rc3379907002@nixpkgs.nixlore.dev>
In-Reply-To: <529863.patch.0da502fd0210@nixpkgs.nixlore.dev>
References: <529863@nixpkgs.nixlore.dev> <529863.patch.0da502fd0210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529863#discussion_r3379907002
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
> @@ -9,20 +9,25 @@
> [...]
>  
> -  cargoHash = "sha256-U8U70nzTmpY6r8J661EJ4CGjx6vWrGovu5m25dvz5sY=";
> +  cargoHash = "sha256-r7AR6Mf13UUeooPV5/8gyp7HvmOeSaOJNotWWqU10SQ=";
>  
>    # Requires nightly features
>    env = {
>      RUSTC_BOOTSTRAP = 1;
> +    # https://github.com/microsoft/edit/releases/tag/v2.0.0

seems these for Linux only, verified on macOS with following change
```
// lib.optionalAttrs stdenv.hostPlatform.isLinux {
    EDIT_CFG_ICUUC_SONAME = "${lib.getLib icu}/lib/libicuuc.so.76";
    EDIT_CFG_ICUI18N_SONAME = "${lib.getLib icu}/lib/libicui18n.so.76";
    EDIT_CFG_ICU_RENAMING_VERSION = 76;
};
```
