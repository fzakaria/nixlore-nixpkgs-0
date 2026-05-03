From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 03 May 2026 00:00:31 +0000
Message-ID: <482821.rc3177391994@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177229448@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177229448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3177391994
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

I can look back at this and see exactly why I needed this change, I can't recall right now what it was exactly but it was causing some issue I just can't recall exactly what specifically right now.
