From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mayo: init at 0.9.0
Date: Fri, 12 Sep 2025 05:01:08 +0000
Message-ID: <442185.rc2342968984@nixpkgs.nixlore.dev>
In-Reply-To: <442185.patch.d6686eb7c4b7@nixpkgs.nixlore.dev>
References: <442185@nixpkgs.nixlore.dev> <442185.patch.d6686eb7c4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442185#discussion_r2342968984
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mayo/package.nix b/pkgs/by-name/ma/mayo/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 mayo $out/bin/mayo
> +    install -Dm755 mayo-conv $out/bin/mayo-conv
> +
> +    runHook postInstall
> +  '';

```suggestion
    pushd ..
    install -Dm444 images/appicon.svg "$out/share/icons/hicolor/scalable/apps/mayo.svg"
    install -Dm444 images/appicon_128.svg "$out/share/icons/hicolor/256x256/apps/mayo.png"
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
      install -Dm444 images/appicons.icns "$out/Applications/Mayo.app/Contents/Resources/mayo.icns"
    ''
  + ''
      popd

      runHook postInstall
    '';

```
