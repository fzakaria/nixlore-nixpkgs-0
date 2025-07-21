From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jcef: replace assert with meta.platforms
Date: Mon, 21 Jul 2025 16:18:57 +0000
Message-ID: <427184.rc2219665320@nixpkgs.nixlore.dev>
In-Reply-To: <427184.patch.bb4f984b8ebe@nixpkgs.nixlore.dev>
References: <427184@nixpkgs.nixlore.dev> <427184.patch.bb4f984b8ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427184#discussion_r2219665320
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -306,5 +303,9 @@ stdenv.mkDerivation rec {
>      description = "Jetbrains' fork of JCEF";
>      license = lib.licenses.bsd3;
>      homepage = "https://github.com/JetBrains/JCEF";
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];

Why these specific platforms and not the full `lib.platforms.linux` list?

The previous assertion was just "not darwin" which would imply all linux platforms are supported.
