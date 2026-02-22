From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino2: properly place macos application
Date: Sun, 22 Feb 2026 13:58:53 +0000
Message-ID: <492931.rc2837881718@nixpkgs.nixlore.dev>
In-Reply-To: <492931.patch.9e5a5bd09cd6@nixpkgs.nixlore.dev>
References: <492931@nixpkgs.nixlore.dev> <492931.patch.9e5a5bd09cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492931#discussion_r2837881718
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatterino2/common.nix b/pkgs/by-name/ch/chatterino2/common.nix
> @@ -55,8 +59,15 @@ stdenv.mkDerivation {
> [...]
> -    mv bin/chatterino.app "$out/Applications/"
> +  installPhase = ''
> +    runHook preInstall
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications
> +    mv bin/chatterino.app $out/Applications
> +    makeBinaryWrapper $out/Applications/chatterino.app/Contents/MacOS/chatterino $out/bin/chatterino

Is there a reason why this can't be a symlink?
