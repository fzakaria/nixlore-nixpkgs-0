From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol-cli: init at 0.17
Date: Mon, 04 Aug 2025 08:15:05 +0000
Message-ID: <430726.rc2250753565@nixpkgs.nixlore.dev>
In-Reply-To: <430726.patch.d5144089f445@nixpkgs.nixlore.dev>
References: <430726@nixpkgs.nixlore.dev> <430726.patch.d5144089f445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430726#discussion_r2250753565
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol-cli/package.nix b/pkgs/by-name/jo/jol-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  gitUpdater,
> +  jre_headless,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Ah, since you also don't compile any C, better use
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
