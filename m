From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Fri, 18 Jul 2025 18:11:28 +0000
Message-ID: <426285.rc2216631335@nixpkgs.nixlore.dev>
In-Reply-To: <426285.rc2215148533@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev> <426285.rc2215148533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#discussion_r2216631335
X-GitHub-Login: Janrupf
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

It doesn't seem to be. Removing this re-exporting yields the following error:

```
jetbrains-jdk-jcef> ./jb/project/tools/linux/scripts/mkimages_x64.sh: line 35: configureFlags: unbound variable
```

Keep in mind that this package now has structured attrs enabled, so that attributes from the derivation are **not** exported as environment variables.
