From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: enable separateDebugInfo (on non-static builds)
Date: Thu, 14 Aug 2025 09:18:18 +0000
Message-ID: <433603.rc2276054073@nixpkgs.nixlore.dev>
In-Reply-To: <433603.rc2276033268@nixpkgs.nixlore.dev>
References: <433603@nixpkgs.nixlore.dev> <433603.rc2276033268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433603#discussion_r2276054073
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
> @@ -230,7 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
>        export MANPATH=$man/share/man:$MANPATH
>      '';
>  
> -  separateDebugInfo = stdenv.hostPlatform.isLinux && enableStatic;
> +  separateDebugInfo = stdenv.hostPlatform.isLinux && !enableStatic;

~~pretty sure [stdenv adds](https://github.com/NixOS/nixpkgs/blob/7198fdca2dfb2a9944cf126205c0c1f45089fc02/pkgs/stdenv/generic/make-derivation.nix#L327) the `isLinux` part on behalf, such that writing it either way is equivalent.~~

~~given that, makes sense to express it the same way as upstream~~ edit: oops, as wolfgangwalther pointed out below this `isLinux` check isn't redundant.
