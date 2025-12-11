From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dyalog: 19.0.50027 -> 20.0.52753
Date: Thu, 11 Dec 2025 20:21:37 +0000
Message-ID: <469934.rc2611952078@nixpkgs.nixlore.dev>
In-Reply-To: <469934.patch.40cb45d465d9@nixpkgs.nixlore.dev>
References: <469934@nixpkgs.nixlore.dev> <469934.patch.40cb45d465d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469934#discussion_r2611952078
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
> @@ -149,9 +180,6 @@ stdenv.mkDerivation (finalAttrs: {
>      for exec in "dyalog" "dyalog.rt"; do
>          patchelf ${dyalogHome}/$exec --add-needed libncurses.so
>      done
> -  ''
> -  + lib.optionalString htmlRendererSupport ''
> -    patchelf ${dyalogHome}/libcef.so --add-needed libudev.so --add-needed libGL.so

Are we sure we can remove libGL.so from here?

I'm getting the following error even just by entering the interpreter:
`
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
`

It doesn't actually cause the HTMLRenderer not to work, just shows the error upon launch.
