From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: use cacert bundle instead of vendored CA file
Date: Tue, 27 Oct 2026 13:02:37 +0000
Message-ID: <578587.rc4388970813@nixpkgs.nixlore.dev>
In-Reply-To: <578587.rc4370145858@nixpkgs.nixlore.dev>
References: <578587@nixpkgs.nixlore.dev> <578587.rc4370145858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578587#discussion_r4388970813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -228,6 +229,13 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  # remove this when https://github.com/renpy/renpy/issues/7466 is resolved

> having cacerts in the closure makes renpy get more rebuilds

cacerts rebuild this package most likely anyhow, it depends on ffmpeg (not even headless) and SDL.

> changing the path when python is updated

Checking if upstream keeps their certs up to date, too.
