From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Fri, 15 May 2026 14:49:13 +0000
Message-ID: <487711.rc3248994736@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3248994736
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -269,6 +271,8 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postBuild
>    '';
>  
> +  electronWrapperArgs = lib.optionalString (commandLineArgs != "") "--add-flags ${commandLineArgs}";

Shouldn't we use `lib.escapeShellArg` here?
```suggestion
  electronWrapperArgs = lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}";
```
