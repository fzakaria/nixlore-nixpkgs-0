From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 2026.02.04 -> 2026.07.18
Date: Sat, 19 Sep 2026 16:41:25 +0000
Message-ID: <555841.rc4053844280@nixpkgs.nixlore.dev>
In-Reply-To: <555841.patch.b136bf6c5a45@nixpkgs.nixlore.dev>
References: <555841@nixpkgs.nixlore.dev> <555841.patch.b136bf6c5a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555841#discussion_r4053844280
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/girara/package.nix b/pkgs/by-name/gi/girara/package.nix
> @@ -59,13 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  doCheck = !stdenv.hostPlatform.isDarwin;
> +  # Tests fail in the Nix sandbox due to dbus-daemon initialization issues
> +  doCheck = false;
>  
>    mesonFlags = [
>      "-Ddocs=disabled" # docs do not seem to be installed
> -    (lib.mesonEnable "tests" (
> -      (stdenv.buildPlatform.canExecute stdenv.hostPlatform) && (!stdenv.hostPlatform.isDarwin)

this can be set to `finalAttrs.finalPackage.doCheck`
