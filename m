From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sun, 19 Apr 2026 11:58:01 +0000
Message-ID: <509216.rc3106780547@nixpkgs.nixlore.dev>
In-Reply-To: <509216.rc3106558477@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev> <509216.rc3106558477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#discussion_r3106780547
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
> @@ -72,19 +51,65 @@ buildRustPackage (finalAttrs: {
> [...]
>    postInstall = ''
>      # Makes it possible to automatically use the V2 CLI API
>      ln -s $out/bin/tectonic $out/bin/nextonic
>    ''
> -  + lib.optionalString clangStdenv.hostPlatform.isLinux ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
>      substituteInPlace dist/appimage/tectonic.desktop \
>        --replace Exec=tectonic Exec=$out/bin/tectonic

> Could you please add a commit to clean this up a bit and use `--replace-fail` instead?

Sure good idea. Done.
