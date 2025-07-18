From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Fri, 18 Jul 2025 06:49:21 +0000
Message-ID: <426285.rc2215148533@nixpkgs.nixlore.dev>
In-Reply-To: <426285.patch.8caacb2e8f3f@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev> <426285.patch.8caacb2e8f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#discussion_r2215148533
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
> @@ -72,12 +74,16 @@ openjdk17.overrideAttrs (oldAttrs: rec {
>  
>      ${lib.optionalString withJcef "cp -r ${jetbrains.jcef} jcef_linux_${arch}"}
>  
> +    # We need to export the configure flags because they below will be used in the
> +    # sed command to patch them into the mkimages script.
> +    export NIX_CONFIGURE_FLAGS="''${configureFlags}"

What's even the purpose of this edit? `configureFlags` are already exported
