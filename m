From: "valeratrades" <valeratrades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.fish: default useBabelfish to true
Date: Sun, 11 Jan 2026 16:18:22 +0000
Message-ID: <477302.rc2679826646@nixpkgs.nixlore.dev>
In-Reply-To: <477302.rc2679401301@nixpkgs.nixlore.dev>
References: <477302@nixpkgs.nixlore.dev> <477302.rc2679401301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477302#discussion_r2679826646
X-GitHub-Login: valeratrades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -46,9 +48,7 @@ let
> 
>    babelfishTranslate =
>      path: name:
> -    pkgs.runCommandLocal "${name}.fish" {
> -      nativeBuildInputs = [ pkgs.babelfish ];
> -    } "babelfish < ${path} > $out;";
> +    pkgs.runCommandLocal "${name}.fish" { } "${lib.getExe pkgs.babelfish} < ${path} > $out;";

oh, nice. If you want, feel free to steal whatever you want from my changes, and fully move the scope over into your pr. Wanna take over for simplicity?
