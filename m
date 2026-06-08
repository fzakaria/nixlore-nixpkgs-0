From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove usage of CSC_IDENTITY_AUTO_DISCOVERY
Date: Mon, 08 Jun 2026 20:52:26 +0000
Message-ID: <523621.rc3376290211@nixpkgs.nixlore.dev>
In-Reply-To: <523621.patch.dd7d6f113460@nixpkgs.nixlore.dev>
References: <523621@nixpkgs.nixlore.dev> <523621.patch.dd7d6f113460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523621#discussion_r3376290211
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
> @@ -64,19 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    sed -i "/afterSign/d" electron-builder-linux-mac.json
> -  ''
> -  + ''
> +    electron_dist="$(mktemp -d)"
> +    cp -r ${electron.dist}/. "$electron_dist"
> +    chmod -R u+w "$electron_dist"
> +
>      npm exec electron-builder -- \

This buildPhase rewrite drops `sed -i "/afterSign/d" electron-builder-linux-mac.json`, which is the regression that breaks the whole drawio cluster on aarch64-darwin.

drawio ships a custom `afterSign` hook (`build/notarize.mjs` → `signQuickLookExtension`) that calls `codesign` directly on the QuickLook `PreviewExtension.appex`. `-c.mac.identity=null` only disables electron-builder's *own* signing — it doesn't stop this custom hook, so the build fails with `codesign: command not found`. master suppressed it with the `sed` line below; maybe we need to restore it:

```suggestion
    chmod -R u+w "$electron_dist"

    # Drop the afterSign notarize hook — it runs `codesign`, which isn't available
    # in the sandbox. -c.mac.identity=null disables electron-builder's own signing
    # but not this custom hook (build/notarize.mjs -> signQuickLookExtension).
    sed -i "/afterSign/d" electron-builder-linux-mac.json

    npm exec electron-builder -- \
```
