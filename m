From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: enable separateDebugInfo (on non-static builds)
Date: Thu, 14 Aug 2025 09:12:13 +0000
Message-ID: <433603.rc2276033268@nixpkgs.nixlore.dev>
In-Reply-To: <433603.patch.2abdb7f7e701@nixpkgs.nixlore.dev>
References: <433603@nixpkgs.nixlore.dev> <433603.patch.2abdb7f7e701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433603#discussion_r2276033268
X-GitHub-Login: Mic92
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

Do we know why this was disabled on macOS?
In the nix repo we do something like this:

```suggestion
  separateDebugInfo = !enableStatic;
```
