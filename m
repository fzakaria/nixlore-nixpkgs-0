From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: fix build on darwin
Date: Tue, 22 Sep 2026 17:13:41 +0000
Message-ID: <565731.rc4074356409@nixpkgs.nixlore.dev>
In-Reply-To: <565731.patch.8261a9ea8a11@nixpkgs.nixlore.dev>
References: <565731@nixpkgs.nixlore.dev> <565731.patch.8261a9ea8a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565731#discussion_r4074356409
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -90,6 +90,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # and renaming the case-hacked directory.
> +    if [ -d packages/component-library/src/themes~nix~case~hack~1 ]; then
> +      rm packages/component-library/src/Themes/Theming.mdx
> +      rmdir packages/component-library/src/Themes
> +      mv packages/component-library/src/themes~nix~case~hack~1 \
> +         packages/component-library/src/themes
> +    fi
>    '';

```suggestion
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
    # On macOS, Nix renames themes/ to themes~nix~case~hack~1/ when it
    # collides with Themes/ on the case-insensitive filesystem, breaking
    # CSS imports like `@actual-app/components/themes/dark.css`. Restore
    # themes/ by removing the unused Themes/Theming.mdx (a Storybook file)
    # and renaming the case-hacked directory.
    rm packages/component-library/src/Themes/Theming.mdx
    rmdir packages/component-library/src/Themes
    mv packages/component-library/src/themes~nix~case~hack~1 \
       packages/component-library/src/themes
  '';
```
