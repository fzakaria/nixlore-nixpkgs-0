From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: 1.3.2 -> 1.4.2
Date: Sat, 01 Aug 2026 21:04:48 +0000
Message-ID: <546367.rc3696633217@nixpkgs.nixlore.dev>
In-Reply-To: <546367.patch.b306f58e91aa@nixpkgs.nixlore.dev>
References: <546367@nixpkgs.nixlore.dev> <546367.patch.b306f58e91aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546367#discussion_r3696633217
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

When overriding phases, you should call the pre and post hooks.
```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm755 SGDBoop \
      $out/bin/SGDBoop

    install -Dm644 res/linux/com.steamgriddb.SGDBoop.desktop \
      $out/share/applications/com.steamgriddb.SGDBoop.desktop

    install -Dm444 res/com.steamgriddb.SGDBoop.svg \
      $out/share/icons/hicolor/scalable/apps/com.steamgriddb.SGDBoop.svg
      
    runHook postInstall
 '';
```
