From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 03 May 2026 18:39:23 +0000
Message-ID: <482821.rc3178579242@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177229448@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177229448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3178579242
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -346,13 +347,14 @@ stdenv.mkDerivation (
> [...]
>        gappsWrapperArgs+=(
> -          ${
> -            # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde
> -            lib.optionalString stdenv.hostPlatform.isLinux
> -              "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdbusmenu ]}"
> -          }
> +          # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdbusmenu ]}

I tracked this down. It was a fix for a Darwin issue that has since been fixed further up in the nix pipeline in another commit. I pulled it out of here.
