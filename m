From: "Daste745" <Daste745@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ss14-launcher: Add aarch64-darwin support
Date: Thu, 03 Dec 2026 16:19:21 +0000
Message-ID: <596841.rc4787739186@nixpkgs.nixlore.dev>
In-Reply-To: <596841.rc4785556066@nixpkgs.nixlore.dev>
References: <596841@nixpkgs.nixlore.dev> <596841.rc4785556066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596841#discussion_r4787739186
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

This gives us the SS4 Launcher MacOS bundle, so it appears in app launchers:
```bash
mkdir -p "$out/Applications"
cp -r "PublishFiles/Space Station 14 Launcher.app" $out/Applications
ln -fs $out/bin/SS14.Launcher "$out/Applications/Space Station 14 Launcher.app/Contents/MacOS/SS14"
```
This doesn't fix the launcher looking for the game bundle in the wrong place though... It still does `open $out/Space Station 14.app`. Analyzing the launcher code (`SS14.Launcher/Models/Connector.cs`):

- It resolves `basePath/../../Space Station 14.app` as the final `appPath`
- `basePath` seems to be `$out/Applications/Space Station 14 Launcher.app` in our package's case
- Log line: `Using app bundle: /nix/store/...-ss14-launcher-0.40.4/Space Station 14.app`

I'm assuming it's trying to resolve the `Applications/` directory, assuming some filesystem hierarchy, which we don't meet... I'm leaving it this way for now.
