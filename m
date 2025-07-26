From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: add support for darwin
Date: Sat, 26 Jul 2025 19:11:15 +0000
Message-ID: <428665.rc2233191757@nixpkgs.nixlore.dev>
In-Reply-To: <428665.patch.e9e5d9c6c5f7@nixpkgs.nixlore.dev>
References: <428665@nixpkgs.nixlore.dev> <428665.patch.e9e5d9c6c5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428665#discussion_r2233191757
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -73,6 +73,15 @@ stdenv.mkDerivation {
> [...]
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p "$out"/Applications/TIC-80.app/Contents/{MacOS,Resources}
> +    cp bin/tic80 "$out"/Applications/TIC-80.app/Contents/MacOS/tic80
> +    cp macosx/tic80.plist "$out"/Applications/TIC-80.app/Contents/Info.plist
> +    cp macosx/tic80.icns "$out"/Applications/TIC-80.app/Contents/Resources/tic80.icns
> +    mkdir -p "$out"/bin
> +    ln -s "$out"/Applications/TIC-80.app/Contents/MacOS/tic80 "$out"/bin/tic80

[The README](https://github.com/nesbox/TIC-80#mac) says to put a wrapper script as `TIC-80/Contents/MacOS/tic80` instead. The arguments they were passing to the real executable didn't seem to be necessary, though. The only reason I can see that doing it this way might cause a problem is if macOS decides to pass its `-psn_0_<var>12345</var>` argument, which TIC-80 doesn't recognize. But I can't tell that macOS even does that anymore.
