From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: make applications a folder (#592785)
Date: Thu, 26 Nov 2026 13:57:30 +0000
Message-ID: <592791.rc4709369856@nixpkgs.nixlore.dev>
In-Reply-To: <592791.patch.cdd5eb06755e@nixpkgs.nixlore.dev>
References: <592791@nixpkgs.nixlore.dev> <592791.patch.cdd5eb06755e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592791#discussion_r4709369856
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
> @@ -255,7 +255,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
>  
> -    ln -s "$desktopItem/share/applications" $out/share/
> +    mkdir -p "$out/share/applications"

`symlinkJoin` with Spotify still drops `discord.desktop` because the FHS wrapper symlinks all of `share`. Both launchers show up with this change in `package.nix`:

```diff
-      ln -s ${finalUnwrapped}/share $out/share
+      mkdir -p "$out/share"
+      cp -rs "${finalUnwrapped}/share/." "$out/share/"
```
