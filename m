From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: drop
Date: Mon, 26 Oct 2026 04:39:04 +0000
Message-ID: <578315.rc4373993806@nixpkgs.nixlore.dev>
In-Reply-To: <578315.patch.9ea5024856f5@nixpkgs.nixlore.dev>
References: <578315@nixpkgs.nixlore.dev> <578315.patch.9ea5024856f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578315#discussion_r4373993806
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatty/package.nix b/pkgs/by-name/ch/chatty/package.nix
> @@ -64,17 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  preFixup = lib.optionalString (plugins != [ ]) ''
> -    gappsWrapperArgs+=(
> -      --prefix PURPLE_PLUGIN_PATH : ${lib.escapeShellArg (pidgin.makePluginPath plugins)}
> -      ${lib.concatMapStringsSep " " (p: p.wrapArgs or "") plugins}
> -    )
> -  '';
> +  mesonFlags = [
> +    (lib.mesonBool "purple" false)

```
> meson.build:1:0: ERROR: Value "false" (of type "string") for option "purple" is not one of the choices. Possible choices are (as string): "enabled", "disabled", "auto".
```
