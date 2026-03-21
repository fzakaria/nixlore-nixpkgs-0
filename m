From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 20:36:46 +0000
Message-ID: <501400.rc2970194639@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2970194639
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkit/common.nix b/pkgs/development/libraries/webkit/common.nix
> @@ -240,7 +259,7 @@ clangStdenv.mkDerivation (finalAttrs: {
>        "-DUSE_APPLE_ICU=OFF"
>        "-DUSE_OPENGL_OR_ES=OFF"
>      ]
> -    ++ lib.optionals (lib.versionOlder gtk4.version "4.0") [
> +    ++ lib.optionals (lib.versionOlder gtk4.version "4.0" || !useGtkPort) [

Same issue as line 221 — `gtk4.version` is evaluated unconditionally, so this would crash for the WPE port after the interface refactor. Put `wpePort` first so the short-circuit prevents `gtk4.version` from being evaluated:
```suggestion
    ++ lib.optionals (wpePort || (gtkPort && lib.versionOlder gtk4.version "4.0")) [
```
