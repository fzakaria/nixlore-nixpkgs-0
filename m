From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trashy: added manpage
Date: Thu, 16 Oct 2025 16:45:17 +0000
Message-ID: <452638.rc2436701825@nixpkgs.nixlore.dev>
In-Reply-To: <452638.patch.7247f9f4ce60@nixpkgs.nixlore.dev>
References: <452638@nixpkgs.nixlore.dev> <452638.patch.7247f9f4ce60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452638#discussion_r2436701825
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trashy/package.nix b/pkgs/by-name/tr/trashy/package.nix
> @@ -19,12 +19,16 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +  postInstall = ''
> +    $out/bin/trash manpage > trashy.1

This needs to be hidden behind the `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform` guard as well, since it's running the executable.
