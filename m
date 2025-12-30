From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyneview: init at 4.6.2
Date: Tue, 30 Dec 2025 00:03:50 +0000
Message-ID: <464441.rc2651966148@nixpkgs.nixlore.dev>
In-Reply-To: <464441.patch.51838f281e40@nixpkgs.nixlore.dev>
References: <464441@nixpkgs.nixlore.dev> <464441.patch.51838f281e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464441#discussion_r2651966148
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyneview/package.nix b/pkgs/by-name/hy/hyneview/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      myFontsConf = makeFontsConf {
> +        fontDirectories = [ ibm-plex ];
> +      };
> +    in
> +    ''
> +      export LD_PRELOAD="${lib.makeLibraryPath [ glib ]}/libglib-2.0.so.0:${lib.makeLibraryPath [ glib ]}/libgio-2.0.so.0:${lib.makeLibraryPath [ glib ]}/libgmodule-2.0.so.0:${
> +        lib.makeLibraryPath [ util-linux ]
> +      }/libmount.so.1"

This repeat `glib` 3 times, which does not useful. A better approach might be to use `makeWrapper` and `wrapProgram` to set the library path. 

```
   nativeBuildInputs = [ makeWrapper ];

   extraInstallCommands = ''
     wrapProgram $out/bin/hyneview \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ glib util-linux ]}"
   '';

```
