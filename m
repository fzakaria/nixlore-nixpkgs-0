From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lima,colima}: use pkill from nixpkgs on non-darwin
Date: Thu, 06 Nov 2025 15:21:29 +0000
Message-ID: <458941.rc2499415774@nixpkgs.nixlore.dev>
In-Reply-To: <458941.rc2497298406@nixpkgs.nixlore.dev>
References: <458941@nixpkgs.nixlore.dev> <458941.rc2497298406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458941#discussion_r2499415774
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
> @@ -40,6 +41,13 @@ buildGoModule (finalAttrs: {
>      substituteInPlace Makefile \
>        --replace-fail 'codesign -f -v --entitlements vz.entitlements -s -' 'codesign -f --entitlements vz.entitlements -s -' \
>        --replace-fail 'rm -rf _output vendor' 'rm -rf _output'
> +  ''
> +  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +    substituteInPlace pkg/networks/commands.go \
> +      --replace-fail '/usr/bin/pkill' '${lib.getExe' procps "pkill"}'

Done.
