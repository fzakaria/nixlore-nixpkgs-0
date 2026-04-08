From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Wed, 08 Apr 2026 17:09:12 +0000
Message-ID: <485812.rc3052970531@nixpkgs.nixlore.dev>
In-Reply-To: <485812.patch.a0b297630fb1@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev> <485812.patch.a0b297630fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#discussion_r3052970531
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -76,25 +90,35 @@ jdk.overrideAttrs (oldAttrs: rec {
> [...]
>            # intentionally omit flag
>            ;;
> +        --with-vendor-version-string=*)
> +          # Replace the flag from the JDK to include that it is JBR and the package version, so it passes the installation tests
> +          realConfigureFlags+=('--with-vendor-version-string="nix/JBR-${version}${lib.optionalString withJcef "-jcef"}"')
> +          ;;
>          *)
>            realConfigureFlags+=("$configureFlag")

Quoting should also work:

```suggestion
        *)
          realConfigureFlags+=("'$configureFlag'")
```
