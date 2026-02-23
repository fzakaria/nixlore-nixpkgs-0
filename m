From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino2: properly place macos application
Date: Mon, 23 Feb 2026 08:58:58 +0000
Message-ID: <492931.rc2839711336@nixpkgs.nixlore.dev>
In-Reply-To: <492931.patch.9e5a5bd09cd6@nixpkgs.nixlore.dev>
References: <492931@nixpkgs.nixlore.dev> <492931.patch.9e5a5bd09cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492931#discussion_r2839711336
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatterino2/common.nix b/pkgs/by-name/ch/chatterino2/common.nix
> @@ -55,8 +55,15 @@ stdenv.mkDerivation {
> [...]
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications $out/bin
> +    mv bin/chatterino.app $out/Applications
> +    ln $out/Applications/chatterino.app/Contents/MacOS/chatterino $out/bin/chatterino
> +  ''
> +  + ''
> +    runHook postInstall
>    '';

this currently breaks the linux build, what do you think about this:

```suggestion
  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
    mkdir -p $out/Applications
    mv $out/bin/chatterino.app $out/Applications
  '';

  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
    ln -s $out/Applications/chatterino.app/Contents/MacOS/chatterino $out/bin/chatterino
  '';
```
