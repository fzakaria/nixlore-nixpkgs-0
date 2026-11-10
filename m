From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix cross build
Date: Tue, 10 Nov 2026 15:30:43 +0000
Message-ID: <582300.rc4526834952@nixpkgs.nixlore.dev>
In-Reply-To: <582300.patch.b78012d61efe@nixpkgs.nixlore.dev>
References: <582300@nixpkgs.nixlore.dev> <582300.patch.b78012d61efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582300#discussion_r4526834952
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -132,7 +137,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    passthru = {
> -    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
> +    tests = {
> +      version = testers.testVersion {
> +        package = finalAttrs.finalPackage;
> +        command = "aws-lc-bssl version";
> +      };

can you drop this one? i intentionally dropped this in favor of the hook, but i think you re-added it when rebasing.
