From: "iivusly" <iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino2: properly place macos application
Date: Tue, 10 Mar 2026 06:34:47 +0000
Message-ID: <492931.rc2909640764@nixpkgs.nixlore.dev>
In-Reply-To: <492931.rc2839711336@nixpkgs.nixlore.dev>
References: <492931@nixpkgs.nixlore.dev> <492931.rc2839711336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492931#discussion_r2909640764
X-GitHub-Login: iivusly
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

Works perfectly!
