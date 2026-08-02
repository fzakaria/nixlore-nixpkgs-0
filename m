From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: 1.3.2 -> 1.4.2
Date: Sun, 02 Aug 2026 14:10:40 +0000
Message-ID: <546367.rc3699293964@nixpkgs.nixlore.dev>
In-Reply-To: <546367.rc3696633217@nixpkgs.nixlore.dev>
References: <546367@nixpkgs.nixlore.dev> <546367.rc3696633217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546367#discussion_r3699293964
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
> @@ -9,27 +9,24 @@
> [...]
> +    install -Dm644 res/linux/com.steamgriddb.SGDBoop.desktop \
> +      $out/share/applications/com.steamgriddb.SGDBoop.desktop
>  
> -  postInstall = ''
> -    rm -r "$out/share/metainfo"
> +    install -Dm444 res/com.steamgriddb.SGDBoop.svg \
> +      $out/share/icons/hicolor/scalable/apps/com.steamgriddb.SGDBoop.svg
>    '';

It's a good practice to always put it there (https://github.com/NixOS/nixpkgs/blob/a35af4fe1007b9d72f6e7348414b177ecf8343f7/pkgs/README.md#new-packages):

> - [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.

Builders (like `stdenv.mkDerivation`) and hooks (like `wrapGApps3Hook`) can add some code before and after phases. `wrapGApps3` [adds some code to the fixup output hooks](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L113), if you override the fixup phase without calling the hooks (`fixupPhase = "";`), the code that `wrapGApps3Hook` adds no longer runs, so you need to call hooks to fix that. (This was not the best example, `fixupPhase` is not that often overridden, and it's not as simple as adding `runHook preFixup; runHook postFixup`)
