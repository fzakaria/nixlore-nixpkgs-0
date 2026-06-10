From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Wed, 10 Jun 2026 00:45:00 +0000
Message-ID: <521761.rc3384734957@nixpkgs.nixlore.dev>
In-Reply-To: <521761.patch.ac6d3384c55f@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.patch.ac6d3384c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3384734957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -63,29 +68,47 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      mkdir -p $out/Applications $out/bin
> +
> +      mv $out/Taisei.app $out/Applications/
> +      # regular symlink will fail here due to resources being missed
> +      makeBinaryWrapper $out/Applications/Taisei.app/Contents/MacOS/Taisei $out/bin/taisei
> +    ''}
>    '';

```suggestion
  lib.optionalString (stdenv.hostPlatform.isLinux && gamemodeSupport) ''
    wrapProgram $out/bin/taisei \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gamemode ]}"
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
    mkdir -p $out/Applications $out/bin

    mv $out/Taisei.app $out/Applications/
    # regular symlink will fail here due to resources being missed
    makeBinaryWrapper $out/Applications/Taisei.app/Contents/MacOS/Taisei $out/bin/taisei
  '';
```
