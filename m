From: "Daste745" <Daste745@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ss14-launcher: Add aarch64-darwin support
Date: Thu, 03 Dec 2026 14:32:05 +0000
Message-ID: <596841.rc4786229114@nixpkgs.nixlore.dev>
In-Reply-To: <596841.rc4785556066@nixpkgs.nixlore.dev>
References: <596841@nixpkgs.nixlore.dev> <596841.rc4785556066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596841#discussion_r4786229114
X-GitHub-Login: Daste745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
> @@ -128,14 +130,26 @@ buildDotnetModule {
> [...]
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    bundle="$out/Space Station 14.app"
> +    cp -r "PublishFiles/Space Station 14 Launcher.app/Contents/Resources/Space Station 14.app" "$bundle"
> +    chmod +x "$bundle/Contents/MacOS/SS14"
> +
> +    # "$out/Space Station 14.app/Contents/MacOS/SS14" loads "../Resources/arm64/bin/SS14.Loader.dll" as the main DLL
> +    mkdir -p "$bundle/Contents/Resources/arm64"
> +    ln -s "$out/lib/SS14.Launcher" "$bundle/Contents/Resources/arm64/bin"

Outputting `Space Station 14 Launcher.app` to `$out/Applications` seems reasonable. I completely missed the fact that the launcher itself isn't being packaged as MacOS bundle. This should also give us a proper entry into launchers (Launchpad etc).

On `$out/Space Station 14.app` - I used this just because the launcher expects the bundle to be there. I'll see if it behaves differently when the launcher bundle is at the correct location.
